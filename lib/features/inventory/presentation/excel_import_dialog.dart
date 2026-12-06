import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mi_negocio/core/database/app_database.dart';
import 'package:mi_negocio/core/money/money.dart';
import 'package:mi_negocio/core/quantity/quantity.dart';
import 'package:mi_negocio/core/theme/app_theme.dart';
import 'package:mi_negocio/features/inventory/application/inventory_providers.dart';
import 'package:mi_negocio/features/inventory/domain/inventory_excel_parser.dart';
import 'package:mi_negocio/features/inventory/domain/inventory_models.dart';

/// Modal wizard for previewing and idempotently importing opening inventory from Excel (CA04).
class ExcelImportDialog extends ConsumerStatefulWidget {
  const ExcelImportDialog({super.key});

  @override
  ConsumerState<ExcelImportDialog> createState() => _ExcelImportDialogState();
}

class _ExcelImportDialogState extends ConsumerState<ExcelImportDialog> {
  final _dateCtrl = TextEditingController(text: formatIsoDate(DateTime.now()));
  ExcelImportPreview? _preview;
  String? _statusMessage;
  bool _isBusy = false;

  @override
  void dispose() {
    _dateCtrl.dispose();
    super.dispose();
  }

  Future<void> _downloadTemplate() async {
    final targetPath = await FilePicker.platform.saveFile(
      dialogTitle: 'Guardar plantilla de inventario inicial',
      fileName: 'plantilla_inventario_minegocio.xlsx',
      type: FileType.custom,
      allowedExtensions: ['xlsx'],
    );
    if (targetPath == null) return;

    final bytes = InventoryExcelParser.buildTemplateBytes();
    await File(targetPath).writeAsBytes(bytes, flush: true);
    if (mounted) {
      setState(
        () => _statusMessage = 'Plantilla guardada en: $targetPath',
      );
    }
  }

  Future<void> _pickAndPreviewExcel() async {
    final countDate = _dateCtrl.text.trim();
    if (!RegExp(r'^\d{4}-\d{2}-\d{2}$').hasMatch(countDate)) {
      setState(
        () => _statusMessage = 'Usa formato de fecha AAAA-MM-DD (ej. 2026-12-05).',
      );
      return;
    }

    final result = await FilePicker.platform.pickFiles(
      dialogTitle: 'Seleccionar archivo Excel de inventario',
      type: FileType.custom,
      allowedExtensions: ['xlsx'],
      withData: true,
    );
    if (result == null || result.files.isEmpty) return;

    final picked = result.files.first;
    setState(() {
      _isBusy = true;
      _statusMessage = null;
    });

    try {
      final bytes =
          picked.bytes ?? await File(picked.path!).readAsBytes();
      final preview = await ref
          .read(inventoryRepositoryProvider)
          .previewExcelOpeningImport(
            bytes: bytes,
            filename: picked.name,
            countDate: countDate,
          );
      setState(() {
        _preview = preview;
        _isBusy = false;
      });
    } catch (e) {
      setState(() {
        _isBusy = false;
        _statusMessage = 'No se pudo leer el archivo Excel: $e';
      });
    }
  }

  Future<void> _confirmImport() async {
    final preview = _preview;
    if (preview == null) return;

    setState(() {
      _isBusy = true;
      _statusMessage = null;
    });

    try {
      final result = await ref
          .read(inventoryRepositoryProvider)
          .commitExcelOpeningImport(preview);
      if (!mounted) return;
      Navigator.of(context).pop(result);
    } catch (e) {
      setState(() {
        _isBusy = false;
        _statusMessage = 'Error al guardar la importación: $e';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final preview = _preview;

    return AlertDialog(
      title: const Text('Importar inventario inicial desde Excel'),
      content: SizedBox(
        width: 680,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Sube un archivo .xlsx con columnas Producto, Cantidad y Precio (además de Variante, Categoría, Unidad, Costo, Mínimo y Presentación opcionales).',
                style: theme.textTheme.bodySmall,
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  SizedBox(
                    width: 170,
                    child: TextField(
                      controller: _dateCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Fecha del conteo',
                        hintText: 'AAAA-MM-DD',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  OutlinedButton.icon(
                    onPressed: _isBusy ? null : _downloadTemplate,
                    icon: const Icon(Icons.download_outlined, size: 18),
                    label: const Text('Descargar plantilla'),
                  ),
                  const SizedBox(width: 10),
                  FilledButton.icon(
                    onPressed: _isBusy ? null : _pickAndPreviewExcel,
                    icon: const Icon(Icons.upload_file_outlined, size: 18),
                    label: const Text('Elegir archivo .xlsx'),
                  ),
                ],
              ),
              if (_statusMessage != null) ...[
                const SizedBox(height: 12),
                Text(_statusMessage!, style: theme.textTheme.bodySmall),
              ],
              if (preview != null) ...[
                const SizedBox(height: 16),
                Wrap(
                  spacing: 10,
                  runSpacing: 8,
                  children: [
                    _CountBadge(
                      label: 'Válidas: ${preview.validRows.length}',
                      color: AppColors.localOnlineDot,
                    ),
                    _CountBadge(
                      label: 'Duplicadas: ${preview.duplicateRows.length}',
                      color: AppColors.practiceDot,
                    ),
                    _CountBadge(
                      label: 'Errores: ${preview.errorRows.length}',
                      color: theme.colorScheme.error,
                    ),
                  ],
                ),
                if (preview.isAlreadyImported) ...[
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.warningSurface,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Text(
                      'Este mismo lote ya fue importado previamente para esta fecha. Para evitar duplicar existencias, no se volverá a sumar.',
                      style: TextStyle(
                        color: AppColors.warningText,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
                const SizedBox(height: 12),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxHeight: 280),
                  child: ListView(
                    shrinkWrap: true,
                    children: [
                      ...preview.validRows.map(
                        (r) => ListTile(
                          dense: true,
                          leading: const Icon(
                            Icons.check_circle_outline,
                            color: AppColors.localOnlineDot,
                            size: 18,
                          ),
                          title: Text(
                            r.variantLabel == null
                                ? r.name
                                : '${r.name} · ${r.variantLabel}',
                          ),
                          subtitle: Text(
                            'Cant: ${Quantity.fromMilli(r.openingQtyMilli).format()} ${r.baseUnit} · Precio: ${Money.fromCop4(r.salePriceCop4).formatCop()} · Costo: ${r.unitCostCop4 == null ? 'Pendiente' : Money.fromCop4(r.unitCostCop4!).formatCop()}',
                          ),
                        ),
                      ),
                      ...preview.duplicateRows.map(
                        (r) => ListTile(
                          dense: true,
                          leading: const Icon(
                            Icons.warning_amber_rounded,
                            color: AppColors.practiceDot,
                            size: 18,
                          ),
                          title: Text('Fila ${r.rowNumber}: ${r.name}'),
                          subtitle: Text(r.issueMessage ?? 'Duplicado'),
                        ),
                      ),
                      ...preview.errorRows.map(
                        (r) => ListTile(
                          dense: true,
                          leading: Icon(
                            Icons.error_outline,
                            color: theme.colorScheme.error,
                            size: 18,
                          ),
                          title: Text(
                            'Fila ${r.rowNumber}: ${r.name.isEmpty ? "Sin nombre" : r.name}',
                          ),
                          subtitle: Text(r.issueMessage ?? 'Error'),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _isBusy ? null : () => Navigator.of(context).pop(null),
          child: const Text('Cancelar'),
        ),
        if (preview != null)
          FilledButton(
            onPressed: (_isBusy || !preview.canImport) ? null : _confirmImport,
            child: Text(
              _isBusy
                  ? 'Importando...'
                  : 'Confirmar apertura (${preview.validRows.length})',
            ),
          ),
      ],
    );
  }
}

class _CountBadge extends StatelessWidget {
  final String label;
  final Color color;

  const _CountBadge({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.4)),
      ),
      child: Text(
        label,
        style: TextStyle(color: color, fontWeight: FontWeight.w600),
      ),
    );
  }
}
