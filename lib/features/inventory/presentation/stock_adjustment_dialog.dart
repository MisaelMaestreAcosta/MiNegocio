import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mi_negocio/core/quantity/quantity.dart';
import 'package:mi_negocio/features/inventory/application/inventory_providers.dart';
import 'package:mi_negocio/features/inventory/domain/inventory_models.dart';

/// Dialog for recording justified stock adjustments (damage, loss, withdrawal, count).
class StockAdjustmentDialog extends ConsumerStatefulWidget {
  final ProductSummary summary;

  const StockAdjustmentDialog({super.key, required this.summary});

  @override
  ConsumerState<StockAdjustmentDialog> createState() =>
      _StockAdjustmentDialogState();
}

class _StockAdjustmentDialogState extends ConsumerState<StockAdjustmentDialog> {
  final _qtyCtrl = TextEditingController(text: '1');
  final _reasonCtrl = TextEditingController();
  StockMovementType _type = StockMovementType.countAdjustment;
  bool _isAddition = false;
  bool _isSaving = false;
  String? _errorText;

  @override
  void dispose() {
    _qtyCtrl.dispose();
    _reasonCtrl.dispose();
    super.dispose();
  }

  bool get _allowsDirectionChoice => _type == StockMovementType.countAdjustment;

  int? _computedDeltaMilli() {
    final qty = Quantity.tryParse(_qtyCtrl.text);
    if (qty == null || qty.milli <= 0) return null;
    final sign = (_allowsDirectionChoice && _isAddition) ? 1 : -1;
    return sign * qty.milli;
  }

  Future<void> _submit() async {
    final deltaMilli = _computedDeltaMilli();
    if (deltaMilli == null) {
      setState(() => _errorText = 'Ingresa una cantidad válida mayor a 0.');
      return;
    }
    final reason = _reasonCtrl.text.trim();
    if (reason.isEmpty) {
      setState(() => _errorText = 'El motivo del ajuste es obligatorio.');
      return;
    }

    setState(() {
      _isSaving = true;
      _errorText = null;
    });

    try {
      await ref
          .read(inventoryRepositoryProvider)
          .recordStockAdjustment(
            productId: widget.summary.product.id,
            type: _type,
            quantityDeltaMilli: deltaMilli,
            reason: reason,
          );
      if (mounted) {
        Navigator.of(context).pop(true);
      }
    } catch (e) {
      setState(() {
        _isSaving = false;
        _errorText = e.toString();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final deltaMilli = _computedDeltaMilli();
    final resultingMilli = deltaMilli == null
        ? null
        : widget.summary.product.currentStockMilli + deltaMilli;

    return AlertDialog(
      title: Text('Ajustar existencias · ${widget.summary.displayName}'),
      content: SizedBox(
        width: 450,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Existencia actual: ${widget.summary.currentStock.format()} ${widget.summary.product.baseUnit}',
              style: theme.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 14),
            DropdownButtonFormField<StockMovementType>(
              initialValue: _type,
              decoration: const InputDecoration(
                labelText: 'Tipo de movimiento',
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(
                  value: StockMovementType.countAdjustment,
                  child: Text('Ajuste por conteo físico'),
                ),
                DropdownMenuItem(
                  value: StockMovementType.damage,
                  child: Text('Producto dañado (salida)'),
                ),
                DropdownMenuItem(
                  value: StockMovementType.loss,
                  child: Text('Pérdida o extravío (salida)'),
                ),
                DropdownMenuItem(
                  value: StockMovementType.personalWithdrawal,
                  child: Text('Retiro personal / hogar (salida)'),
                ),
              ],
              onChanged: (value) {
                if (value == null) return;
                setState(() {
                  _type = value;
                  if (!_allowsDirectionChoice) _isAddition = false;
                });
              },
            ),
            if (_allowsDirectionChoice) ...[
              const SizedBox(height: 12),
              SegmentedButton<bool>(
                segments: const [
                  ButtonSegment(value: false, label: Text('Restar (faltante)')),
                  ButtonSegment(value: true, label: Text('Sumar (sobrante)')),
                ],
                selected: {_isAddition},
                onSelectionChanged: (values) {
                  setState(() => _isAddition = values.first);
                },
              ),
            ],
            const SizedBox(height: 12),
            TextField(
              controller: _qtyCtrl,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                labelText: 'Cantidad (${widget.summary.product.baseUnit})',
                border: const OutlineInputBorder(),
              ),
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _reasonCtrl,
              maxLines: 2,
              decoration: const InputDecoration(
                labelText: 'Motivo obligatorio',
                hintText: 'Ej. Se mojó con la lluvia / conteo físico de estante',
                border: OutlineInputBorder(),
              ),
            ),
            if (resultingMilli != null) ...[
              const SizedBox(height: 12),
              Text(
                'Existencia resultante: ${Quantity.fromMilli(resultingMilli).format()} ${widget.summary.product.baseUnit}',
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: resultingMilli < 0 ? theme.colorScheme.error : null,
                ),
              ),
            ],
            if (_errorText != null) ...[
              const SizedBox(height: 10),
              Text(
                _errorText!,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.error,
                ),
              ),
            ],
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: _isSaving ? null : () => Navigator.of(context).pop(false),
          child: const Text('Cancelar'),
        ),
        FilledButton(
          onPressed: _isSaving ? null : _submit,
          child: Text(_isSaving ? 'Guardando...' : 'Confirmar ajuste'),
        ),
      ],
    );
  }
}
