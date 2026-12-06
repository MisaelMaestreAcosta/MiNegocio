import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mi_negocio/core/money/money.dart';
import 'package:mi_negocio/core/quantity/quantity.dart';
import 'package:mi_negocio/core/theme/app_theme.dart';
import 'package:mi_negocio/features/inventory/application/inventory_providers.dart';
import 'package:mi_negocio/features/inventory/domain/inventory_models.dart';

/// Modal form to create or edit a product with live margin feedback (RN01 / CA01).
class ProductFormDialog extends ConsumerStatefulWidget {
  final ProductSummary? existing;

  const ProductFormDialog({super.key, this.existing});

  @override
  ConsumerState<ProductFormDialog> createState() => _ProductFormDialogState();
}

class _ProductFormDialogState extends ConsumerState<ProductFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameCtrl;
  late final TextEditingController _variantCtrl;
  late final TextEditingController _categoryCtrl;
  late final TextEditingController _unitCtrl;
  late final TextEditingController _priceCtrl;
  late final TextEditingController _costCtrl;
  late final TextEditingController _minStockCtrl;
  late final TextEditingController _initialStockCtrl;
  late final TextEditingController _presNameCtrl;
  late final TextEditingController _presUnitsCtrl;

  bool _isSaving = false;
  String? _errorText;

  bool get _isEditing => widget.existing != null;

  @override
  void initState() {
    super.initState();
    final e = widget.existing;
    _nameCtrl = TextEditingController(text: e?.product.name ?? '');
    _variantCtrl = TextEditingController(text: e?.product.variantLabel ?? '');
    _categoryCtrl = TextEditingController(text: e?.categoryName ?? '');
    _unitCtrl = TextEditingController(text: e?.product.baseUnit ?? 'unidad');
    _priceCtrl = TextEditingController(
      text: e == null ? '' : e.salePrice.toRoundedPesos().toString(),
    );
    _costCtrl = TextEditingController(
      text: e?.unitCost == null ? '' : e!.unitCost!.toRoundedPesos().toString(),
    );
    _minStockCtrl = TextEditingController(
      text: e == null ? '0' : e.minStock.format(),
    );
    _initialStockCtrl = TextEditingController(text: '0');
    _presNameCtrl = TextEditingController();
    _presUnitsCtrl = TextEditingController();
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _variantCtrl.dispose();
    _categoryCtrl.dispose();
    _unitCtrl.dispose();
    _priceCtrl.dispose();
    _costCtrl.dispose();
    _minStockCtrl.dispose();
    _initialStockCtrl.dispose();
    _presNameCtrl.dispose();
    _presUnitsCtrl.dispose();
    super.dispose();
  }

  Money? _parsePesos(String raw) {
    final clean = raw.trim().replaceAll('.', '').replaceAll(',', '');
    if (clean.isEmpty) return null;
    final val = int.tryParse(clean);
    if (val == null || val < 0) return null;
    return Money.fromPesos(val);
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final salePrice = _parsePesos(_priceCtrl.text);
    if (salePrice == null) {
      setState(() => _errorText = 'Ingresa un precio de venta válido.');
      return;
    }

    final costRaw = _costCtrl.text.trim();
    Money? unitCost;
    if (costRaw.isNotEmpty) {
      unitCost = _parsePesos(costRaw);
      if (unitCost == null) {
        setState(() => _errorText = 'El costo unitario ingresado no es válido.');
        return;
      }
    }

    final minQty = Quantity.tryParse(_minStockCtrl.text);
    if (minQty == null || minQty.isNegative) {
      setState(() => _errorText = 'El stock mínimo debe ser 0 o mayor.');
      return;
    }

    var initialQtyMilli = 0;
    if (!_isEditing) {
      final initQty = Quantity.tryParse(_initialStockCtrl.text);
      if (initQty == null || initQty.isNegative) {
        setState(() => _errorText = 'La cantidad inicial debe ser 0 o mayor.');
        return;
      }
      initialQtyMilli = initQty.milli;
    }

    int? presUnitsMilli;
    final presName = _presNameCtrl.text.trim();
    if (!_isEditing && presName.isNotEmpty) {
      final presQty = Quantity.tryParse(_presUnitsCtrl.text);
      if (presQty == null || !presQty.isPositive) {
        setState(
          () => _errorText =
              'Indica cuántas unidades trae la presentación "$presName".',
        );
        return;
      }
      presUnitsMilli = presQty.milli;
    }

    setState(() {
      _isSaving = true;
      _errorText = null;
    });

    try {
      await ref
          .read(inventoryRepositoryProvider)
          .saveProduct(
            existingId: widget.existing?.product.id,
            name: _nameCtrl.text,
            variantLabel: _variantCtrl.text,
            categoryName: _categoryCtrl.text,
            baseUnit: _unitCtrl.text,
            salePrice: salePrice,
            unitCost: unitCost,
            minStockMilli: minQty.milli,
            initialStockMilli: initialQtyMilli,
            presentationName: presName.isEmpty ? null : presName,
            unitsPerPresentationMilli: presUnitsMilli,
          );
      if (mounted) {
        Navigator.of(context).pop(true);
      }
    } catch (e) {
      setState(() {
        _isSaving = false;
        _errorText = e.toString().replaceFirst('Bad state: ', '');
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final price = _parsePesos(_priceCtrl.text);
    final cost = _parsePesos(_costCtrl.text);
    final profitEval = price == null
        ? null
        : ProfitabilityCalculator.evaluate(salePrice: price, unitCost: cost);

    return AlertDialog(
      title: Text(_isEditing ? 'Editar producto' : 'Nuevo producto'),
      content: SizedBox(
        width: 540,
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Expanded(
                      flex: 3,
                      child: TextFormField(
                        controller: _nameCtrl,
                        decoration: const InputDecoration(
                          labelText: 'Nombre del producto *',
                          border: OutlineInputBorder(),
                        ),
                        validator: (v) => (v == null || v.trim().isEmpty)
                            ? 'Obligatorio'
                            : null,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      flex: 2,
                      child: TextFormField(
                        controller: _variantCtrl,
                        decoration: const InputDecoration(
                          labelText: 'Variante (opcional)',
                          hintText: 'Ej. 100 hojas / Negro',
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _categoryCtrl,
                        decoration: const InputDecoration(
                          labelText: 'Categoría',
                          hintText: 'Ej. Cuadernos, Escritura',
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextFormField(
                        controller: _unitCtrl,
                        decoration: const InputDecoration(
                          labelText: 'Unidad base de venta',
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _costCtrl,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'Costo unitario (opcional)',
                          hintText: 'Vacío = costo pendiente',
                          border: OutlineInputBorder(),
                        ),
                        onChanged: (_) => setState(() {}),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextFormField(
                        controller: _priceCtrl,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'Precio de venta (COP) *',
                          border: OutlineInputBorder(),
                        ),
                        onChanged: (_) => setState(() {}),
                        validator: (v) => _parsePesos(v ?? '') == null
                            ? 'Precio inválido'
                            : null,
                      ),
                    ),
                  ],
                ),
                if (cost != null) ...[
                  const SizedBox(height: 8),
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton.icon(
                      onPressed: () {
                        final suggested =
                            ProfitabilityCalculator.suggestSalePrice(
                              unitCost: cost,
                              targetMarginBps: 3000,
                            );
                        _priceCtrl.text = suggested.toRoundedPesos().toString();
                        setState(() {});
                      },
                      icon: const Icon(Icons.auto_fix_high, size: 16),
                      label: Text(
                        'Sugerir precio (30% margen): ${ProfitabilityCalculator.suggestSalePrice(unitCost: cost, targetMarginBps: 3000).formatCop()}',
                      ),
                    ),
                  ),
                ],
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: profitEval != null && profitEval.isLoss
                        ? theme.colorScheme.errorContainer
                        : (theme.brightness == Brightness.dark
                              ? AppColors.darkCanvas
                              : AppColors.lightCanvas),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: theme.dividerColor),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Rentabilidad proyectada:'),
                      Text(
                        profitEval == null || profitEval.isCostPending
                            ? 'Costo pendiente'
                            : '${profitEval.unitProfit!.formatCop()} (${profitEval.grossMarginPercent?.toStringAsFixed(1) ?? '-'} %)',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: profitEval != null && profitEval.isLoss
                              ? theme.colorScheme.error
                              : null,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _minStockCtrl,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: const InputDecoration(
                          labelText: 'Stock mínimo de alerta',
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                    if (!_isEditing) ...[
                      const SizedBox(width: 12),
                      Expanded(
                        child: TextFormField(
                          controller: _initialStockCtrl,
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          decoration: const InputDecoration(
                            labelText: 'Existencias iniciales',
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
                if (!_isEditing) ...[
                  const SizedBox(height: 14),
                  Text(
                    'Equivalencia de compra (opcional)',
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        flex: 3,
                        child: TextFormField(
                          controller: _presNameCtrl,
                          decoration: const InputDecoration(
                            labelText: 'Presentación',
                            hintText: 'Ej. Caja x12',
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        flex: 2,
                        child: TextFormField(
                          controller: _presUnitsCtrl,
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          decoration: const InputDecoration(
                            labelText: 'Unidades que trae',
                            hintText: 'Ej. 12',
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                    ],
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
        ),
      ),
      actions: [
        TextButton(
          onPressed: _isSaving ? null : () => Navigator.of(context).pop(false),
          child: const Text('Cancelar'),
        ),
        FilledButton(
          onPressed: _isSaving ? null : _submit,
          child: Text(_isSaving ? 'Guardando...' : 'Guardar'),
        ),
      ],
    );
  }
}

/// Dialog to manage bulk purchase presentations (e.g., Caja x12 -> 12 units).
class PresentationsDialog extends ConsumerStatefulWidget {
  final ProductSummary summary;

  const PresentationsDialog({super.key, required this.summary});

  @override
  ConsumerState<PresentationsDialog> createState() =>
      _PresentationsDialogState();
}

class _PresentationsDialogState extends ConsumerState<PresentationsDialog> {
  final _nameCtrl = TextEditingController();
  final _unitsCtrl = TextEditingController();
  String? _errorText;
  bool _isBusy = false;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _unitsCtrl.dispose();
    super.dispose();
  }

  Future<void> _addPresentation() async {
    final name = _nameCtrl.text.trim();
    final units = Quantity.tryParse(_unitsCtrl.text);
    if (name.isEmpty) {
      setState(() => _errorText = 'Escribe el nombre de la presentación.');
      return;
    }
    if (units == null || !units.isPositive) {
      setState(() => _errorText = 'Indica una equivalencia mayor a 0.');
      return;
    }

    setState(() {
      _isBusy = true;
      _errorText = null;
    });

    try {
      await ref
          .read(inventoryRepositoryProvider)
          .savePresentation(
            productId: widget.summary.product.id,
            name: name,
            unitsPerPresentationMilli: units.milli,
          );
      _nameCtrl.clear();
      _unitsCtrl.clear();
      setState(() => _isBusy = false);
    } catch (e) {
      setState(() {
        _isBusy = false;
        _errorText = e.toString();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final productsAsync = ref.watch(productSummariesProvider);
    final currentSummary =
        productsAsync.valueOrNull
            ?.where((s) => s.product.id == widget.summary.product.id)
            .firstOrNull ??
        widget.summary;

    return AlertDialog(
      title: Text('Presentaciones · ${currentSummary.displayName}'),
      content: SizedBox(
        width: 480,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Define cuántas unidades de venta (${currentSummary.product.baseUnit}) trae cada presentación de compra.',
              style: theme.textTheme.bodySmall,
            ),
            const SizedBox(height: 14),
            if (currentSummary.presentations.isEmpty)
              const Text('No hay presentaciones registradas todavía.')
            else
              ...currentSummary.presentations.map(
                (p) => ListTile(
                  dense: true,
                  contentPadding: EdgeInsets.zero,
                  title: Text(p.presentationName),
                  subtitle: Text(
                    'Equivale a ${Quantity.fromMilli(p.unitsPerPresentationMilli).format()} ${currentSummary.product.baseUnit}',
                  ),
                  trailing: IconButton(
                    tooltip: 'Eliminar presentación',
                    icon: const Icon(Icons.delete_outline, size: 19),
                    onPressed: _isBusy
                        ? null
                        : () => ref
                              .read(inventoryRepositoryProvider)
                              .deactivatePresentation(p.id),
                  ),
                ),
              ),
            const Divider(height: 22),
            Row(
              children: [
                Expanded(
                  flex: 3,
                  child: TextField(
                    controller: _nameCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Nueva presentación',
                      hintText: 'Ej. Caja x12',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  flex: 2,
                  child: TextField(
                    controller: _unitsCtrl,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: const InputDecoration(
                      labelText: 'Unidades',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                FilledButton(
                  onPressed: _isBusy ? null : _addPresentation,
                  child: const Text('Agregar'),
                ),
              ],
            ),
            if (_errorText != null) ...[
              const SizedBox(height: 8),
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
        FilledButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cerrar'),
        ),
      ],
    );
  }
}
