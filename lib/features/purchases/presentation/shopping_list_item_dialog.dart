import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mi_negocio/core/money/money.dart';
import 'package:mi_negocio/core/quantity/quantity.dart';
import 'package:mi_negocio/features/inventory/application/inventory_providers.dart';
import 'package:mi_negocio/features/inventory/domain/inventory_models.dart';
import 'package:mi_negocio/features/purchases/application/purchases_providers.dart';

/// Modal dialog to add a catalog or custom item to the planned shopping list.
class ShoppingListItemDialog extends ConsumerStatefulWidget {
  const ShoppingListItemDialog({super.key});

  @override
  ConsumerState<ShoppingListItemDialog> createState() =>
      _ShoppingListItemDialogState();
}

class _ShoppingListItemDialogState
    extends ConsumerState<ShoppingListItemDialog> {
  final _customNameCtrl = TextEditingController();
  final _qtyCtrl = TextEditingController(text: '1');
  final _costCtrl = TextEditingController(text: '0');
  final _notesCtrl = TextEditingController();

  bool _useCatalog = true;
  ProductSummary? _selectedProduct;
  String? _selectedPresentationId;
  bool _isSaving = false;
  String? _errorText;

  @override
  void dispose() {
    _customNameCtrl.dispose();
    _qtyCtrl.dispose();
    _costCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  int? _parsePesosCop4(String raw) {
    final clean = raw.trim().replaceAll('.', '').replaceAll(',', '');
    if (clean.isEmpty) return 0;
    final val = int.tryParse(clean);
    if (val == null || val < 0) return null;
    return Money.fromPesos(val).cop4;
  }

  void _recomputeEstimate() {
    final product = _selectedProduct;
    if (!_useCatalog || product == null || product.unitCost == null) return;
    final qty = Quantity.tryParse(_qtyCtrl.text);
    if (qty == null || !qty.isPositive) return;

    var unitsPerPresMilli = Quantity.scale;
    if (_selectedPresentationId != null) {
      final pres = product.presentations
          .where((p) => p.id == _selectedPresentationId)
          .firstOrNull;
      if (pres != null) {
        unitsPerPresMilli = pres.unitsPerPresentationMilli;
      }
    }

    final totalUnitsMilli =
        (BigInt.from(qty.milli) * BigInt.from(unitsPerPresMilli)) ~/
        BigInt.from(Quantity.scale);
    final estCop4 =
        (BigInt.from(product.unitCost!.cop4) * totalUnitsMilli) ~/
        BigInt.from(Quantity.scale);
    _costCtrl.text = Money.fromCop4(estCop4.toInt()).toRoundedPesos().toString();
  }

  Future<void> _submit() async {
    final qty = Quantity.tryParse(_qtyCtrl.text);
    if (qty == null || !qty.isPositive) {
      setState(() => _errorText = 'Ingresa una cantidad mayor a 0.');
      return;
    }
    final estCop4 = _parsePesosCop4(_costCtrl.text);
    if (estCop4 == null) {
      setState(() => _errorText = 'Costo estimado inválido.');
      return;
    }

    if (_useCatalog && _selectedProduct == null) {
      setState(() => _errorText = 'Selecciona un producto del catálogo.');
      return;
    }
    if (!_useCatalog && _customNameCtrl.text.trim().isEmpty) {
      setState(() => _errorText = 'Escribe el nombre del artículo.');
      return;
    }

    setState(() {
      _isSaving = true;
      _errorText = null;
    });

    try {
      await ref
          .read(purchasesRepositoryProvider)
          .addShoppingListItem(
            productId: _useCatalog ? _selectedProduct!.product.id : null,
            customItemName: _useCatalog ? null : _customNameCtrl.text,
            presentationId: _useCatalog ? _selectedPresentationId : null,
            plannedQtyMilli: qty.milli,
            estimatedLineCostCop4: estCop4,
            notes: _notesCtrl.text,
          );
      if (mounted) Navigator.of(context).pop(true);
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
    final products =
        ref.watch(productSummariesProvider).valueOrNull ?? const [];

    return AlertDialog(
      title: const Text('Agregar a lista de compras'),
      content: SizedBox(
        width: 460,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SegmentedButton<bool>(
              segments: const [
                ButtonSegment(value: true, label: Text('Producto existente')),
                ButtonSegment(value: false, label: Text('Artículo nuevo')),
              ],
              selected: {_useCatalog},
              onSelectionChanged: (v) {
                setState(() => _useCatalog = v.first);
              },
            ),
            const SizedBox(height: 14),
            if (_useCatalog) ...[
              DropdownButtonFormField<String>(
                initialValue: _selectedProduct?.product.id,
                decoration: const InputDecoration(
                  labelText: 'Producto *',
                  border: OutlineInputBorder(),
                ),
                items: [
                  for (final p in products)
                    DropdownMenuItem(
                      value: p.product.id,
                      child: Text(p.displayName),
                    ),
                ],
                onChanged: (id) {
                  setState(() {
                    _selectedProduct = products
                        .where((p) => p.product.id == id)
                        .firstOrNull;
                    _selectedPresentationId = null;
                    _recomputeEstimate();
                  });
                },
              ),
              if (_selectedProduct != null &&
                  _selectedProduct!.presentations.isNotEmpty) ...[
                const SizedBox(height: 12),
                DropdownButtonFormField<String?>(
                  initialValue: _selectedPresentationId,
                  decoration: const InputDecoration(
                    labelText: 'Presentación',
                    border: OutlineInputBorder(),
                  ),
                  items: [
                    DropdownMenuItem<String?>(
                      value: null,
                      child: Text(
                        '${_selectedProduct!.product.baseUnit} (unidad base)',
                      ),
                    ),
                    for (final pres in _selectedProduct!.presentations)
                      DropdownMenuItem<String?>(
                        value: pres.id,
                        child: Text(
                          '${pres.presentationName} (${Quantity.fromMilli(pres.unitsPerPresentationMilli).format()})',
                        ),
                      ),
                  ],
                  onChanged: (presId) {
                    setState(() {
                      _selectedPresentationId = presId;
                      _recomputeEstimate();
                    });
                  },
                ),
              ],
            ] else
              TextField(
                controller: _customNameCtrl,
                decoration: const InputDecoration(
                  labelText: 'Nombre del artículo *',
                  border: OutlineInputBorder(),
                ),
              ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _qtyCtrl,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: const InputDecoration(
                      labelText: 'Cantidad planeada',
                      border: OutlineInputBorder(),
                    ),
                    onChanged: (_) => setState(_recomputeEstimate),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextField(
                    controller: _costCtrl,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Costo estimado (COP)',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _notesCtrl,
              decoration: const InputDecoration(
                labelText: 'Notas (opcional)',
                border: OutlineInputBorder(),
              ),
            ),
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
          child: Text(_isSaving ? 'Guardando...' : 'Agregar'),
        ),
      ],
    );
  }
}
