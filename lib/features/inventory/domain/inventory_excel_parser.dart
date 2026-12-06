import 'dart:convert';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:excel/excel.dart';
import 'package:mi_negocio/core/money/money.dart';
import 'package:mi_negocio/core/quantity/quantity.dart';

import 'inventory_models.dart';

/// Parses and validates Excel (.xlsx) files for opening inventory import (CA04).
class InventoryExcelParser {
  const InventoryExcelParser._();

  /// Parses an `.xlsx` byte payload into valid, duplicate and error row buckets
  /// along with a deterministic SHA-256 [ExcelImportPreview.operationKey].
  static ExcelImportPreview parseBytes({
    required Uint8List bytes,
    required String filename,
    required String countDate,
    required Set<String> existingProductKeys,
  }) {
    final excel = Excel.decodeBytes(bytes);
    if (excel.tables.isEmpty) {
      return ExcelImportPreview(
        operationKey: _computeBatchHash(countDate, const []),
        sourceFilename: filename,
        countDate: countDate,
        validRows: const [],
        duplicateRows: const [],
        errorRows: const [
          ExcelImportRow(
            rowNumber: 1,
            name: '',
            variantLabel: null,
            categoryName: null,
            baseUnit: 'unidad',
            openingQtyMilli: 0,
            salePriceCop4: 0,
            unitCostCop4: null,
            minStockMilli: 0,
            presentationName: null,
            unitsPerPresentationMilli: null,
            status: ExcelRowStatus.error,
            issueMessage: 'El archivo Excel no contiene hojas con datos.',
          ),
        ],
      );
    }

    final sheet = excel.tables.values.firstWhere(
      (s) => s.rows.isNotEmpty,
      orElse: () => excel.tables.values.first,
    );

    if (sheet.rows.isEmpty) {
      return ExcelImportPreview(
        operationKey: _computeBatchHash(countDate, const []),
        sourceFilename: filename,
        countDate: countDate,
        validRows: const [],
        duplicateRows: const [],
        errorRows: const [],
      );
    }

    final headerMap = _buildHeaderIndex(sheet.rows.first);
    if (!headerMap.containsKey('name') || !headerMap.containsKey('price')) {
      return ExcelImportPreview(
        operationKey: _computeBatchHash(countDate, const []),
        sourceFilename: filename,
        countDate: countDate,
        validRows: const [],
        duplicateRows: const [],
        errorRows: const [
          ExcelImportRow(
            rowNumber: 1,
            name: '',
            variantLabel: null,
            categoryName: null,
            baseUnit: 'unidad',
            openingQtyMilli: 0,
            salePriceCop4: 0,
            unitCostCop4: null,
            minStockMilli: 0,
            presentationName: null,
            unitsPerPresentationMilli: null,
            status: ExcelRowStatus.error,
            issueMessage:
                'Faltan columnas obligatorias: Producto (o Nombre) y Precio.',
          ),
        ],
      );
    }

    final validRows = <ExcelImportRow>[];
    final duplicateRows = <ExcelImportRow>[];
    final errorRows = <ExcelImportRow>[];
    final batchSignatureRows = <ExcelImportRow>[];
    final seenInFile = <String>{};

    for (var rowIdx = 1; rowIdx < sheet.rows.length; rowIdx++) {
      final row = sheet.rows[rowIdx];
      if (_isEmptyRow(row)) continue;

      final excelRowNum = rowIdx + 1;
      final name = _cellText(row, headerMap['name'])?.trim() ?? '';
      final variant = _emptyToNull(_cellText(row, headerMap['variant']));
      final category = _emptyToNull(_cellText(row, headerMap['category']));
      final baseUnit =
          _emptyToNull(_cellText(row, headerMap['unit'])) ?? 'unidad';

      if (name.isEmpty) {
        errorRows.add(
          _errorRow(
            rowNumber: excelRowNum,
            name: '',
            variant: variant,
            category: category,
            baseUnit: baseUnit,
            message: 'El nombre del producto es obligatorio.',
          ),
        );
        continue;
      }

      final priceRaw = _cellText(row, headerMap['price']);
      final priceCop4 = _parseCop4(priceRaw);
      if (priceCop4 == null || priceCop4 < 0) {
        errorRows.add(
          _errorRow(
            rowNumber: excelRowNum,
            name: name,
            variant: variant,
            category: category,
            baseUnit: baseUnit,
            message: 'Precio de venta inválido.',
          ),
        );
        continue;
      }

      final qtyRaw = _cellText(row, headerMap['quantity']);
      final qtyMilli = qtyRaw == null || qtyRaw.trim().isEmpty
          ? 0
          : Quantity.tryParse(qtyRaw)?.milli;
      if (qtyMilli == null || qtyMilli < 0) {
        errorRows.add(
          _errorRow(
            rowNumber: excelRowNum,
            name: name,
            variant: variant,
            category: category,
            baseUnit: baseUnit,
            message: 'Cantidad inicial inválida.',
          ),
        );
        continue;
      }

      final costRaw = _cellText(row, headerMap['cost']);
      int? unitCostCop4;
      if (costRaw != null && costRaw.trim().isNotEmpty) {
        unitCostCop4 = _parseCop4(costRaw);
        if (unitCostCop4 == null || unitCostCop4 < 0) {
          errorRows.add(
            _errorRow(
              rowNumber: excelRowNum,
              name: name,
              variant: variant,
              category: category,
              baseUnit: baseUnit,
              message: 'Costo unitario inválido.',
            ),
          );
          continue;
        }
      }

      final minRaw = _cellText(row, headerMap['minStock']);
      final minMilli = minRaw == null || minRaw.trim().isEmpty
          ? 0
          : Quantity.tryParse(minRaw)?.milli;
      if (minMilli == null || minMilli < 0) {
        errorRows.add(
          _errorRow(
            rowNumber: excelRowNum,
            name: name,
            variant: variant,
            category: category,
            baseUnit: baseUnit,
            message: 'Stock mínimo inválido.',
          ),
        );
        continue;
      }

      final presentationName =
          _emptyToNull(_cellText(row, headerMap['presentation']));
      final unitsPerPresRaw = _cellText(row, headerMap['unitsPerPresentation']);
      int? unitsPerPresMilli;
      if (presentationName != null) {
        unitsPerPresMilli = unitsPerPresRaw == null
            ? null
            : Quantity.tryParse(unitsPerPresRaw)?.milli;
        if (unitsPerPresMilli == null || unitsPerPresMilli <= 0) {
          errorRows.add(
            _errorRow(
              rowNumber: excelRowNum,
              name: name,
              variant: variant,
              category: category,
              baseUnit: baseUnit,
              message:
                  'La presentación "$presentationName" requiere unidades por presentación mayores a 0.',
            ),
          );
          continue;
        }
      }

      final key = buildProductIdentityKey(name, variant);
      final parsedRow = ExcelImportRow(
        rowNumber: excelRowNum,
        name: name,
        variantLabel: variant,
        categoryName: category,
        baseUnit: baseUnit,
        openingQtyMilli: qtyMilli,
        salePriceCop4: priceCop4,
        unitCostCop4: unitCostCop4,
        minStockMilli: minMilli,
        presentationName: presentationName,
        unitsPerPresentationMilli: unitsPerPresMilli,
        status: ExcelRowStatus.valid,
        issueMessage: null,
      );

      if (seenInFile.contains(key)) {
        duplicateRows.add(
          ExcelImportRow(
            rowNumber: excelRowNum,
            name: name,
            variantLabel: variant,
            categoryName: category,
            baseUnit: baseUnit,
            openingQtyMilli: qtyMilli,
            salePriceCop4: priceCop4,
            unitCostCop4: unitCostCop4,
            minStockMilli: minMilli,
            presentationName: presentationName,
            unitsPerPresentationMilli: unitsPerPresMilli,
            status: ExcelRowStatus.duplicate,
            issueMessage: 'Producto repetido dentro del archivo.',
          ),
        );
        continue;
      }

      seenInFile.add(key);
      // Include every unique parsed row from the file in the batch hash so
      // re-uploading the same file produces the same idempotency key (CA04).
      batchSignatureRows.add(parsedRow);

      if (existingProductKeys.contains(key)) {
        duplicateRows.add(
          ExcelImportRow(
            rowNumber: excelRowNum,
            name: name,
            variantLabel: variant,
            categoryName: category,
            baseUnit: baseUnit,
            openingQtyMilli: qtyMilli,
            salePriceCop4: priceCop4,
            unitCostCop4: unitCostCop4,
            minStockMilli: minMilli,
            presentationName: presentationName,
            unitsPerPresentationMilli: unitsPerPresMilli,
            status: ExcelRowStatus.duplicate,
            issueMessage:
                'Ya existe un producto activo con este nombre y variante.',
          ),
        );
        continue;
      }

      validRows.add(parsedRow);
    }

    final operationKey = _computeBatchHash(countDate, batchSignatureRows);
    return ExcelImportPreview(
      operationKey: operationKey,
      sourceFilename: filename,
      countDate: countDate,
      validRows: validRows,
      duplicateRows: duplicateRows,
      errorRows: errorRows,
    );
  }

  /// Generates a ready-to-fill Excel (.xlsx) template with Spanish headers
  /// and one example stationery product row.
  static Uint8List buildTemplateBytes() {
    final excel = Excel.createExcel();
    final sheetName = excel.getDefaultSheet() ?? 'Inventario';
    final sheet = excel[sheetName];

    final headers = [
      TextCellValue('Producto'),
      TextCellValue('Variante'),
      TextCellValue('Categoria'),
      TextCellValue('Unidad'),
      TextCellValue('Cantidad'),
      TextCellValue('Precio'),
      TextCellValue('Costo'),
      TextCellValue('Minimo'),
      TextCellValue('Presentacion'),
      TextCellValue('UnidadesPorPresentacion'),
    ];
    sheet.appendRow(headers);

    sheet.appendRow([
      TextCellValue('Cuaderno cuadriculado'),
      TextCellValue('100 hojas'),
      TextCellValue('Cuadernos'),
      TextCellValue('unidad'),
      IntCellValue(24),
      IntCellValue(6500),
      IntCellValue(3800),
      IntCellValue(10),
      TextCellValue('Paquete x12'),
      IntCellValue(12),
    ]);

    final encoded = excel.encode();
    return Uint8List.fromList(encoded ?? const <int>[]);
  }

  static Map<String, int> _buildHeaderIndex(List<Data?> headerRow) {
    final map = <String, int>{};
    for (var col = 0; col < headerRow.length; col++) {
      final raw = headerRow[col]?.value?.toString() ?? '';
      final norm = _normalizeHeader(raw);
      if (norm.isEmpty) continue;

      if (const {'producto', 'nombre', 'articulo', 'name'}.contains(norm)) {
        map['name'] = col;
      } else if (const {'variante', 'referencia', 'variant'}.contains(norm)) {
        map['variant'] = col;
      } else if (const {'categoria', 'category'}.contains(norm)) {
        map['category'] = col;
      } else if (const {'unidad', 'unidad_base', 'unit'}.contains(norm)) {
        map['unit'] = col;
      } else if (const {
        'cantidad',
        'cantidad_inicial',
        'existencias',
        'stock',
        'quantity',
      }.contains(norm)) {
        map['quantity'] = col;
      } else if (const {
        'precio',
        'precio_venta',
        'valor_venta',
        'price',
      }.contains(norm)) {
        map['price'] = col;
      } else if (const {
        'costo',
        'costo_unitario',
        'cost',
      }.contains(norm)) {
        map['cost'] = col;
      } else if (const {
        'minimo',
        'stock_minimo',
        'min_stock',
      }.contains(norm)) {
        map['minStock'] = col;
      } else if (const {'presentacion', 'presentation'}.contains(norm)) {
        map['presentation'] = col;
      } else if (const {
        'unidadesporpresentacion',
        'unidades_por_presentacion',
        'equivalencia',
        'units_per_presentation',
      }.contains(norm)) {
        map['unitsPerPresentation'] = col;
      }
    }
    return map;
  }

  static String _normalizeHeader(String raw) {
    final lower = raw.trim().toLowerCase();
    const accents = {
      'á': 'a',
      'é': 'e',
      'í': 'i',
      'ó': 'o',
      'ú': 'u',
      'ñ': 'n',
    };
    final sb = StringBuffer();
    for (final rune in lower.runes) {
      final ch = String.fromCharCode(rune);
      sb.write(accents[ch] ?? ch);
    }
    return sb
        .toString()
        .replaceAll(RegExp(r'[\s\-]+'), '_')
        .replaceAll(RegExp(r'[^a-z0-9_]'), '');
  }

  static bool _isEmptyRow(List<Data?> row) {
    for (final cell in row) {
      final val = cell?.value?.toString().trim() ?? '';
      if (val.isNotEmpty) return false;
    }
    return true;
  }

  static String? _cellText(List<Data?> row, int? colIndex) {
    if (colIndex == null || colIndex < 0 || colIndex >= row.length) {
      return null;
    }
    final cell = row[colIndex];
    final val = cell?.value;
    if (val == null) return null;
    return switch (val) {
      TextCellValue() => val.value.text ?? val.value.toString(),
      IntCellValue() => val.value.toString(),
      DoubleCellValue() => val.value.toString(),
      _ => val.toString(),
    };
  }

  static String? _emptyToNull(String? value) {
    final trimmed = value?.trim();
    if (trimmed == null || trimmed.isEmpty) return null;
    return trimmed;
  }

  /// Parses numeric COP amounts (allows `.` or `,` or currency symbols) into cop4.
  static int? _parseCop4(String? raw) {
    if (raw == null) return null;
    var cleaned = raw.trim().replaceAll(r'$', '').replaceAll(' ', '');
    if (cleaned.isEmpty) return null;

    // Handle trailing ".0" produced by Excel numeric cells.
    if (RegExp(r'^\d+\.0+$').hasMatch(cleaned)) {
      cleaned = cleaned.split('.').first;
    }
    // Strip Colombian thousands dot separators when formatted like 6.500 or 12.000.
    if (RegExp(r'^\d{1,3}(\.\d{3})+$').hasMatch(cleaned)) {
      cleaned = cleaned.replaceAll('.', '');
    }

    final normalized = cleaned.replaceAll(',', '.');
    final match = RegExp(r'^(-?\d+)(?:\.(\d+))?$').firstMatch(normalized);
    if (match == null) return null;

    final whole = int.tryParse(match.group(1)!);
    if (whole == null) return null;

    final frac = match.group(2) ?? '';
    final paddedFrac = frac.padRight(4, '0').substring(0, 4);
    final sub = int.parse(paddedFrac);
    final sign = whole < 0 ? -1 : 1;
    return sign * (whole.abs() * Money.scale + sub);
  }

  static ExcelImportRow _errorRow({
    required int rowNumber,
    required String name,
    required String? variant,
    required String? category,
    required String baseUnit,
    required String message,
  }) {
    return ExcelImportRow(
      rowNumber: rowNumber,
      name: name,
      variantLabel: variant,
      categoryName: category,
      baseUnit: baseUnit,
      openingQtyMilli: 0,
      salePriceCop4: 0,
      unitCostCop4: null,
      minStockMilli: 0,
      presentationName: null,
      unitsPerPresentationMilli: null,
      status: ExcelRowStatus.error,
      issueMessage: message,
    );
  }

  static String _computeBatchHash(
    String countDate,
    List<ExcelImportRow> rows,
  ) {
    final rowKeys = rows
        .map(
          (r) => [
            buildProductIdentityKey(r.name, r.variantLabel),
            r.baseUnit.toLowerCase(),
            r.openingQtyMilli,
            r.salePriceCop4,
            r.unitCostCop4 ?? 'null',
            r.minStockMilli,
            r.presentationName ?? '',
            r.unitsPerPresentationMilli ?? '',
          ].join(':'),
        )
        .toList()
      ..sort();
    final canonical = [countDate, ...rowKeys].join('|');
    return 'opening-import-${sha256.convert(utf8.encode(canonical))}';
  }
}
