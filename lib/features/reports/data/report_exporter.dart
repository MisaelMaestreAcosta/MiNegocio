import 'dart:typed_data';

import 'package:mi_negocio/core/money/money.dart';
import 'package:mi_negocio/core/quantity/quantity.dart';
import 'package:mi_negocio/features/reports/domain/report_models.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

/// Formats [ProfitLossReport] exports into Excel-ready UTF-8 CSV and printable PDF (RF-028).
class ReportExporter {
  const ReportExporter._();

  /// Generates a UTF-8 with BOM CSV breakdown for Excel / LibreOffice Calc.
  static String buildProfitLossCsv(ProfitLossReport report) {
    final buffer = StringBuffer('\uFEFF');

    void writeRow(List<Object?> cells) {
      buffer.writeln(cells.map((c) => _escapeCsv(c?.toString() ?? '')).join(','));
    }

    writeRow(['MiNegocio - Estado de Ganancias y Perdidas']);
    writeRow(['Periodo', '${report.range.startDate} a ${report.range.endDate}']);
    writeRow(['Estado de completitud', report.reliability.labelEs]);
    writeRow([]);

    writeRow(['RESUMEN DE GANANCIAS Y PERDIDAS', 'VALOR_COP']);
    writeRow([
      'Ventas efectivas del periodo',
      _pesosString(report.totalEffectiveSalesCop4),
    ]);
    writeRow([
      'Ventas detalladas por item',
      _pesosString(report.itemizedSalesCop4),
    ]);
    writeRow([
      'Ventas globales sin desglose',
      _pesosString(report.unitemizedSalesCop4),
    ]);
    writeRow([
      'Costo de mercancia y servicios con costo conocido',
      _pesosString(report.knownCostOfSalesCop4),
    ]);
    writeRow([
      'Ganancia bruta sustentada',
      _pesosString(report.supportedGrossProfitCop4),
    ]);
    writeRow([
      'Gastos operativos asignados al negocio',
      _pesosString(report.allocatedBusinessExpensesCop4),
    ]);
    writeRow([
      'Perdidas y danos de inventario valorados',
      _pesosString(report.inventoryLossesCop4),
    ]);
    writeRow([
      'Ganancia neta estimada',
      _pesosString(report.estimatedNetProfitCop4),
    ]);
    writeRow([]);

    if (report.completenessWarnings.isNotEmpty) {
      writeRow(['ADVERTENCIAS DE COMPLETITUD']);
      for (final warning in report.completenessWarnings) {
        writeRow([warning]);
      }
      writeRow([]);
    }

    writeRow(['EFECTIVO Y ACTIVOS (SEPARADO DE LA GANANCIA)', 'VALOR_COP']);
    writeRow([
      'Entradas comerciales de caja y Nequi',
      _pesosString(report.cashFlow.commercialInflowsCop4),
    ]);
    writeRow([
      'Salidas comerciales (compras, gastos, devoluciones)',
      _pesosString(report.cashFlow.commercialOutflowsCop4),
    ]);
    writeRow([
      'Flujo operativo neto',
      _pesosString(report.cashFlow.netOperatingCashFlowCop4),
    ]);
    writeRow([
      'Aportes menos retiros personales del dueno',
      _pesosString(report.cashFlow.ownerTransfersNetCop4),
    ]);
    writeRow([
      'Valor del inventario activo a costo unitario',
      _pesosString(report.inventoryValuation.totalAssetValueCop4),
    ]);
    writeRow([]);

    if (report.expensesByCategory.isNotEmpty) {
      writeRow(['GASTOS POR CATEGORIA', 'REGISTROS', 'MONTO_NEGOCIO_COP']);
      for (final cat in report.expensesByCategory) {
        writeRow([
          cat.categoryName,
          cat.expenseCount,
          _pesosString(cat.businessAmountCop4),
        ]);
      }
      writeRow([]);
    }

    if (report.topSellingItems.isNotEmpty) {
      writeRow([
        'PRODUCTOS Y SERVICIOS MAS VENDIDOS',
        'CANTIDAD_NETA',
        'INGRESO_NETO_COP',
        'GANANCIA_BRUTA_COP',
      ]);
      for (final item in report.topSellingItems) {
        writeRow([
          item.itemName,
          Quantity.fromMilli(item.netQuantityMilli).format(),
          _pesosString(item.netRevenueCop4),
          item.grossProfitCop4 == null
              ? 'Pendiente'
              : _pesosString(item.grossProfitCop4!),
        ]);
      }
      writeRow([]);
    }

    writeRow([
      'DESGLOSE DIARIO',
      'ESTADO_CIERRE',
      'VENTAS_EFECTIVAS_COP',
      'GANANCIA_BRUTA_COP',
      'GASTOS_NEGOCIO_COP',
    ]);
    for (final day in report.dailyBreakdown) {
      writeRow([
        day.date,
        day.status.dbValue,
        _pesosString(day.effectiveSalesCop4),
        _pesosString(day.supportedGrossProfitCop4),
        _pesosString(day.allocatedExpensesCop4),
      ]);
    }

    return buffer.toString();
  }

  /// Generates an A4 PDF document summarizing the P&L statement, cash separation and rankings.
  static Future<Uint8List> buildProfitLossPdf(ProfitLossReport report) async {
    final doc = pw.Document();

    String cop(int cop4) => _asciiSafe(Money.fromCop4(cop4).formatCop());

    doc.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(28),
        build: (context) => [
          pw.Text(
            'MiNegocio - Estado de Ganancias y Perdidas',
            style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold),
          ),
          pw.SizedBox(height: 4),
          pw.Text(
            'Periodo: ${report.range.startDate} al ${report.range.endDate} (${_asciiSafe(report.range.preset.labelEs)})',
            style: const pw.TextStyle(fontSize: 11, color: PdfColors.grey700),
          ),
          pw.Text(
            'Confiabilidad: ${_asciiSafe(report.reliability.labelEs)}',
            style: const pw.TextStyle(fontSize: 11, color: PdfColors.grey700),
          ),
          pw.SizedBox(height: 14),
          if (report.completenessWarnings.isNotEmpty) ...[
            pw.Container(
              padding: const pw.EdgeInsets.all(10),
              decoration: pw.BoxDecoration(
                color: PdfColors.amber50,
                border: pw.Border.all(color: PdfColors.amber400),
                borderRadius: pw.BorderRadius.circular(4),
              ),
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Text(
                    'Notas de completitud contable:',
                    style: pw.TextStyle(
                      fontSize: 10,
                      fontWeight: pw.FontWeight.bold,
                    ),
                  ),
                  pw.SizedBox(height: 4),
                  for (final w in report.completenessWarnings)
                    pw.Text(
                      '- ${_asciiSafe(w)}',
                      style: const pw.TextStyle(fontSize: 9),
                    ),
                ],
              ),
            ),
            pw.SizedBox(height: 14),
          ],
          pw.Text(
            'Estado de Resultados (COP)',
            style: pw.TextStyle(fontSize: 13, fontWeight: pw.FontWeight.bold),
          ),
          pw.SizedBox(height: 6),
          pw.TableHelper.fromTextArray(
            headers: const ['Concepto', 'Valor'],
            headerStyle: pw.TextStyle(
              fontWeight: pw.FontWeight.bold,
              fontSize: 10,
            ),
            cellStyle: const pw.TextStyle(fontSize: 10),
            columnWidths: const {
              0: pw.FlexColumnWidth(3),
              1: pw.FlexColumnWidth(1.4),
            },
            data: [
              ['Ventas efectivas del periodo', cop(report.totalEffectiveSalesCop4)],
              ['  - Ventas detalladas por item', cop(report.itemizedSalesCop4)],
              ['  - Ventas globales sin desglose', cop(report.unitemizedSalesCop4)],
              ['(-) Costo conocido de ventas y servicios', cop(report.knownCostOfSalesCop4)],
              ['(=) Ganancia bruta sustentada', cop(report.supportedGrossProfitCop4)],
              ['(-) Gastos operativos del negocio', cop(report.allocatedBusinessExpensesCop4)],
              ['(-) Perdidas / danos de inventario', cop(report.inventoryLossesCop4)],
              ['(=) Ganancia neta estimada', cop(report.estimatedNetProfitCop4)],
            ],
          ),
          pw.SizedBox(height: 16),
          pw.Text(
            'Efectivo y Activos (Separado de la Ganancia)',
            style: pw.TextStyle(fontSize: 13, fontWeight: pw.FontWeight.bold),
          ),
          pw.SizedBox(height: 6),
          pw.TableHelper.fromTextArray(
            headers: const ['Indicador', 'Valor'],
            headerStyle: pw.TextStyle(
              fontWeight: pw.FontWeight.bold,
              fontSize: 10,
            ),
            cellStyle: const pw.TextStyle(fontSize: 10),
            columnWidths: const {
              0: pw.FlexColumnWidth(3),
              1: pw.FlexColumnWidth(1.4),
            },
            data: [
              ['Entradas comerciales (ventas)', cop(report.cashFlow.commercialInflowsCop4)],
              ['Salidas comerciales (compras, gastos, devol.)', cop(report.cashFlow.commercialOutflowsCop4)],
              ['Flujo operativo neto', cop(report.cashFlow.netOperatingCashFlowCop4)],
              ['Aportes menos retiros personales', cop(report.cashFlow.ownerTransfersNetCop4)],
              ['Valor actual de inventario (costo unitario)', cop(report.inventoryValuation.totalAssetValueCop4)],
            ],
          ),
          if (report.expensesByCategory.isNotEmpty) ...[
            pw.SizedBox(height: 16),
            pw.Text(
              'Gastos del Negocio por Categoria',
              style: pw.TextStyle(fontSize: 13, fontWeight: pw.FontWeight.bold),
            ),
            pw.SizedBox(height: 6),
            pw.TableHelper.fromTextArray(
              headers: const ['Categoria', 'Registros', 'Monto negocio'],
              headerStyle: pw.TextStyle(
                fontWeight: pw.FontWeight.bold,
                fontSize: 10,
              ),
              cellStyle: const pw.TextStyle(fontSize: 10),
              data: [
                for (final c in report.expensesByCategory)
                  [
                    _asciiSafe(c.categoryName),
                    '${c.expenseCount}',
                    cop(c.businessAmountCop4),
                  ],
              ],
            ),
          ],
          if (report.topSellingItems.isNotEmpty) ...[
            pw.SizedBox(height: 16),
            pw.Text(
              'Top Productos y Servicios por Ingreso',
              style: pw.TextStyle(fontSize: 13, fontWeight: pw.FontWeight.bold),
            ),
            pw.SizedBox(height: 6),
            pw.TableHelper.fromTextArray(
              headers: const ['Item', 'Cantidad neta', 'Ingreso neto', 'Ganancia bruta'],
              headerStyle: pw.TextStyle(
                fontWeight: pw.FontWeight.bold,
                fontSize: 10,
              ),
              cellStyle: const pw.TextStyle(fontSize: 9),
              data: [
                for (final item in report.topSellingItems)
                  [
                    _asciiSafe(item.itemName),
                    Quantity.fromMilli(item.netQuantityMilli).format(),
                    cop(item.netRevenueCop4),
                    item.grossProfitCop4 == null
                        ? 'Pendiente'
                        : cop(item.grossProfitCop4!),
                  ],
              ],
            ),
          ],
        ],
      ),
    );

    return doc.save();
  }

  static String _pesosString(int cop4) =>
      Money.fromCop4(cop4).toRoundedPesos().toString();

  static String _escapeCsv(String value) {
    if (value.contains(',') || value.contains('"') || value.contains('\n')) {
      return '"${value.replaceAll('"', '""')}"';
    }
    return value;
  }

  /// Replaces characters outside Helvetica Latin-1 so built-in PDF fonts render cleanly.
  static String _asciiSafe(String text) {
    return text
        .replaceAll('á', 'a')
        .replaceAll('é', 'e')
        .replaceAll('í', 'i')
        .replaceAll('ó', 'o')
        .replaceAll('ú', 'u')
        .replaceAll('ñ', 'n')
        .replaceAll('Á', 'A')
        .replaceAll('É', 'E')
        .replaceAll('Í', 'I')
        .replaceAll('Ó', 'O')
        .replaceAll('Ú', 'U')
        .replaceAll('Ñ', 'N')
        .replaceAll('·', '-')
        .replaceAll('↔', '-');
  }
}
