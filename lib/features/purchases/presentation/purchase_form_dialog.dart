import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mi_negocio/core/database/app_database.dart';
import 'package:mi_negocio/core/money/money.dart';
import 'package:mi_negocio/core/quantity/quantity.dart';
import 'package:mi_negocio/core/theme/app_theme.dart';
import 'package:mi_negocio/features/inventory/application/inventory_providers.dart';
import 'package:mi_negocio/features/inventory/domain/inventory_models.dart';
import 'package:mi_negocio/features/purchases/application/purchases_providers.dart';
import 'package:mi_negocio/features/purchases/domain/purchase_cost_calculator.dart';
import 'package:mi_negocio/features/purchases/domain/purchase_models.dart';
import 'package:uuid/uuid.dart';

/// Modal form to record a supplier purchase with bulk-to-unit conversion and idempotency.
class PurchaseFormDialog extends ConsumerStatefulWidget {
  final List<PurchaseLineDraft> initialLines;
  final List<String> shoppingListItemIds;

  const PurchaseFormDialog({
    super.key,
    this.initialLines = const [],
    this.shoppingListItemIds = const [],
  });

  @override
  ConsumerState<PurchaseFormDialog> createState() => _PurchaseFormDialogState();
}

class _PurchaseFormDialogState extends ConsumerState<PurchaseFormDialog> {
  // Generated once when opening the flow so retries never duplicate stock (RN08 / CA04).
  final String _operationKey = 'purchase-${const Uuid().v7()}';

  final _dateCtrl = TextEditingController(text: formatIsoDate(DateTime.now()));
  final _invoiceCtrl = TextEditingController();
  final _extraCostCtrl = TextEditingController(text: '0');
  final _cashPortionCtrl = TextEditingController(text: '0');
  final _nequiPortionCtrl = TextEditingController(text: '0');
  final _notesCtrl = TextEditingController();

  final List<_EditablePurchaseLine> _lines = [];
  String? _selectedSupplierId;
  PurchasePaymentMethod _paymentMethod = PurchasePaymentMethod.cash;
  AdditionalCostAllocation _extraAllocation =
      AdditionalCostAllocation.proratedToCost;
  bool _isSaving = false;
  String? _errorText;

  @override
  void initState() {
    super.initState();
    for (final draft in widget.initialLines) {
      _lines.add(
        _EditablePurchaseLine(
          productId: draft.productId,
          presentationId: draft.presentationId,
          qtyText: Quantity.fromMilli(draft.presentationQtyMilli).format(),
          costText: Money.fromCop4(draft.lineCostCop4).toRoundedPesos().toString(),
        ),
      );
    }
    if (_lines.isEmpty) {
      _lines.add(_EditablePurchaseLine());
    }
  }

  @override
  void dispose() {
    _dateCtrl.dispose();
    _invoiceCtrl.dispose();
    _extraCostCtrl.dispose();
    _cashPortionCtrl.dispose();
    _nequiPortionCtrl.dispose();
    _notesCtrl.dispose();
    for (final line in _lines) {
      line.dispose();
    }
    super.dispose();
  }

  int? _parsePesosCop4(String raw) {
    final clean = raw.trim().replaceAll('.', '').replaceAll(',', '');
    if (clean.isEmpty) return 0;
    final parsed = int.tryParse(clean);
    if (parsed == null || parsed < 0) return null;
    return Money.fromPesos(parsed).cop4;
  }

  List<PurchaseLineDraft>? _buildDrafts(List<ProductSummary> products) {
    final productById = {for (final p in products) p.product.id: p};
    final drafts = <PurchaseLineDraft>[];

    for (final line in _lines) {
      final product = line.productId == null
          ? null
          : productById[line.productId];
      if (product == null) return null;

      final qty = Quantity.tryParse(line.qtyCtrl.text);
      if (qty == null || !qty.isPositive) return null;

      final costCop4 = _parsePesosCop4(line.costCtrl.text);
      if (costCop4 == null) return null;

      var unitsPerPresMilli = Quantity.scale;
      String? presName;
      if (line.presentationId != null) {
        final pres = product.presentations
            .where((p) => p.id == line.presentationId)
            .firstOrNull;
        if (pres != null) {
          unitsPerPresMilli = pres.unitsPerPresentationMilli;
          presName = pres.presentationName;
        }
      }

      drafts.add(
        PurchaseLineDraft(
          productId: product.product.id,
          productName: product.displayName,
          presentationId: line.presentationId,
          presentationName: presName,
          presentationQtyMilli: qty.milli,
          unitsPerPresentationMilli: unitsPerPresMilli,
          lineCostCop4: costCop4,
        ),
      );
    }
    return drafts;
  }

  Future<void> _submit(List<ProductSummary> products) async {
    final purchaseDate = _dateCtrl.text.trim();
    if (!RegExp(r'^\d{4}-\d{2}-\d{2}$').hasMatch(purchaseDate)) {
      setState(() => _errorText = 'Usa formato de fecha AAAA-MM-DD.');
      return;
    }

    final drafts = _buildDrafts(products);
    if (drafts == null || drafts.isEmpty) {
      setState(
        () => _errorText =
            'Verifica que cada fila tenga producto, cantidad mayor a 0 y costo válido.',
      );
      return;
    }

    final extraCop4 = _parsePesosCop4(_extraCostCtrl.text);
    if (extraCop4 == null) {
      setState(() => _errorText = 'Costo adicional inválido.');
      return;
    }

    int? cashCop4;
    int? nequiCop4;
    if (_paymentMethod == PurchasePaymentMethod.mixed) {
      cashCop4 = _parsePesosCop4(_cashPortionCtrl.text);
      nequiCop4 = _parsePesosCop4(_nequiPortionCtrl.text);
      if (cashCop4 == null || nequiCop4 == null) {
        setState(() => _errorText = 'Revisa los montos de pago mixto.');
        return;
      }
    }

    setState(() {
      _isSaving = true;
      _errorText = null;
    });

    try {
      final result = await ref
          .read(purchasesRepositoryProvider)
          .recordPurchase(
            operationKey: _operationKey,
            supplierId: _selectedSupplierId,
            purchaseDate: purchaseDate,
            invoiceRef: _invoiceCtrl.text,
            lines: drafts,
            additionalCostsCop4: extraCop4,
            additionalCostAllocation: _extraAllocation,
            paymentMethod: _paymentMethod,
            cashPortionCop4: cashCop4,
            nequiPortionCop4: nequiCop4,
            notes: _notesCtrl.text,
            shoppingListItemIds: widget.shoppingListItemIds,
          );
      if (mounted) {
        Navigator.of(context).pop(result);
      }
    } catch (e) {
      setState(() {
        _isSaving = false;
        _errorText = e.toString().replaceFirst('Invalid argument(s): ', '');
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final products =
        ref.watch(productSummariesProvider).valueOrNull ?? const [];
    final suppliers =
        ref.watch(supplierSummariesProvider).valueOrNull ?? const [];

    final subtotalCop4 = _lines.fold<int>(
      0,
      (sum, line) => sum + (_parsePesosCop4(line.costCtrl.text) ?? 0),
    );
    final extraCop4 = _parsePesosCop4(_extraCostCtrl.text) ?? 0;
    final totalCop4 = subtotalCop4 + extraCop4;

    return AlertDialog(
      title: const Text('Registrar compra de mercancía'),
      content: SizedBox(
        width: 780,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    flex: 3,
                    child: DropdownButtonFormField<String?>(
                      initialValue: _selectedSupplierId,
                      decoration: const InputDecoration(
                        labelText: 'Proveedor (opcional)',
                        border: OutlineInputBorder(),
                      ),
                      items: [
                        const DropdownMenuItem<String?>(
                          value: null,
                          child: Text('Sin proveedor específico'),
                        ),
                        for (final s in suppliers)
                          DropdownMenuItem<String?>(
                            value: s.supplier.id,
                            child: Text(s.supplier.name),
                          ),
                      ],
                      onChanged: (v) => setState(() => _selectedSupplierId = v),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    flex: 2,
                    child: TextField(
                      controller: _dateCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Fecha (AAAA-MM-DD)',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    flex: 2,
                    child: TextField(
                      controller: _invoiceCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Factura / Referencia',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Artículos recibidos',
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () {
                      setState(() => _lines.add(_EditablePurchaseLine()));
                    },
                    icon: const Icon(Icons.add, size: 18),
                    label: const Text('Agregar línea'),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              for (var i = 0; i < _lines.length; i++)
                _buildLineCard(context, i, products),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _extraCostCtrl,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Gastos adicionales (transporte/flete)',
                        border: OutlineInputBorder(),
                      ),
                      onChanged: (_) => setState(() {}),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: DropdownButtonFormField<AdditionalCostAllocation>(
                      initialValue: _extraAllocation,
                      decoration: const InputDecoration(
                        labelText: 'Tratamiento del adicional',
                        border: OutlineInputBorder(),
                      ),
                      items: const [
                        DropdownMenuItem(
                          value: AdditionalCostAllocation.proratedToCost,
                          child: Text('Prorratear al costo de artículos'),
                        ),
                        DropdownMenuItem(
                          value: AdditionalCostAllocation.separateExpense,
                          child: Text('Registrar como gasto separado'),
                        ),
                      ],
                      onChanged: (v) {
                        if (v != null) setState(() => _extraAllocation = v);
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<PurchasePaymentMethod>(
                      initialValue: _paymentMethod,
                      decoration: const InputDecoration(
                        labelText: 'Medio de pago',
                        border: OutlineInputBorder(),
                      ),
                      items: const [
                        DropdownMenuItem(
                          value: PurchasePaymentMethod.cash,
                          child: Text('Efectivo (caja)'),
                        ),
                        DropdownMenuItem(
                          value: PurchasePaymentMethod.nequi,
                          child: Text('Nequi'),
                        ),
                        DropdownMenuItem(
                          value: PurchasePaymentMethod.mixed,
                          child: Text('Mixto (Efectivo + Nequi)'),
                        ),
                        DropdownMenuItem(
                          value: PurchasePaymentMethod.externalPersonal,
                          child: Text('Fondo externo / personal'),
                        ),
                      ],
                      onChanged: (v) {
                        if (v != null) setState(() => _paymentMethod = v);
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextField(
                      controller: _notesCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Notas (opcional)',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                ],
              ),
              if (_paymentMethod == PurchasePaymentMethod.mixed) ...[
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _cashPortionCtrl,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'Parte en efectivo (COP)',
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextField(
                        controller: _nequiPortionCtrl,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'Parte en Nequi (COP)',
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: theme.brightness == Brightness.dark
                      ? AppColors.darkCanvas
                      : AppColors.lightCanvas,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: theme.dividerColor),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Subtotal mercancía: ${Money.fromCop4(subtotalCop4).formatCop()}  ·  Adicionales: ${Money.fromCop4(extraCop4).formatCop()}',
                    ),
                    Text(
                      'Total compra: ${Money.fromCop4(totalCop4).formatCop()}',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: AppColors.primary,
                      ),
                    ),
                  ],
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
      ),
      actions: [
        TextButton(
          onPressed: _isSaving ? null : () => Navigator.of(context).pop(null),
          child: const Text('Cancelar'),
        ),
        FilledButton(
          onPressed: _isSaving ? null : () => _submit(products),
          child: Text(_isSaving ? 'Guardando...' : 'Confirmar ingreso'),
        ),
      ],
    );
  }

  Widget _buildLineCard(
    BuildContext context,
    int index,
    List<ProductSummary> products,
  ) {
    final line = _lines[index];
    final theme = Theme.of(context);
    final selectedProduct = products
        .where((p) => p.product.id == line.productId)
        .firstOrNull;

    var unitsPerPresMilli = Quantity.scale;
    if (selectedProduct != null && line.presentationId != null) {
      final pres = selectedProduct.presentations
          .where((p) => p.id == line.presentationId)
          .firstOrNull;
      if (pres != null) {
        unitsPerPresMilli = pres.unitsPerPresentationMilli;
      }
    }

    final qty = Quantity.tryParse(line.qtyCtrl.text);
    final costCop4 = _parsePesosCop4(line.costCtrl.text);
    String? previewText;
    if (selectedProduct != null &&
        qty != null &&
        qty.isPositive &&
        costCop4 != null) {
      final totalBaseUnitsMilli =
          PurchaseCostCalculator.computeTotalBaseUnitsMilli(
            presentationQtyMilli: qty.milli,
            unitsPerPresentationMilli: unitsPerPresMilli,
          );
      final computed = PurchaseCostCalculator.allocateAndComputeLines(
        lines: [
          PurchaseLineDraft(
            productId: selectedProduct.product.id,
            productName: selectedProduct.displayName,
            presentationId: line.presentationId,
            presentationQtyMilli: qty.milli,
            unitsPerPresentationMilli: unitsPerPresMilli,
            lineCostCop4: costCop4,
          ),
        ],
        additionalCostsCop4: 0,
        allocation: AdditionalCostAllocation.none,
      ).single;
      previewText =
          'Ingresan ${Quantity.fromMilli(totalBaseUnitsMilli).format()} ${selectedProduct.product.baseUnit} · Costo base: ${Money.fromCop4(computed.computedUnitCostCop4).formatCop()}/u';
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: theme.dividerColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                flex: 3,
                child: DropdownButtonFormField<String>(
                  initialValue: line.productId,
                  decoration: const InputDecoration(
                    labelText: 'Producto *',
                    isDense: true,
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
                      line.productId = id;
                      line.presentationId = null;
                    });
                  },
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                flex: 2,
                child: DropdownButtonFormField<String?>(
                  initialValue: line.presentationId,
                  decoration: const InputDecoration(
                    labelText: 'Presentación',
                    isDense: true,
                    border: OutlineInputBorder(),
                  ),
                  items: [
                    DropdownMenuItem<String?>(
                      value: null,
                      child: Text(
                        selectedProduct == null
                            ? 'Unidad base (x1)'
                            : '${selectedProduct.product.baseUnit} (x1)',
                      ),
                    ),
                    if (selectedProduct != null)
                      for (final pres in selectedProduct.presentations)
                        DropdownMenuItem<String?>(
                          value: pres.id,
                          child: Text(
                            '${pres.presentationName} (${Quantity.fromMilli(pres.unitsPerPresentationMilli).format()})',
                          ),
                        ),
                  ],
                  onChanged: (presId) {
                    setState(() => line.presentationId = presId);
                  },
                ),
              ),
              const SizedBox(width: 10),
              SizedBox(
                width: 95,
                child: TextField(
                  controller: line.qtyCtrl,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: const InputDecoration(
                    labelText: 'Cant.',
                    isDense: true,
                    border: OutlineInputBorder(),
                  ),
                  onChanged: (_) => setState(() {}),
                ),
              ),
              const SizedBox(width: 10),
              SizedBox(
                width: 130,
                child: TextField(
                  controller: line.costCtrl,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Costo línea',
                    isDense: true,
                    border: OutlineInputBorder(),
                  ),
                  onChanged: (_) => setState(() {}),
                ),
              ),
              if (_lines.length > 1)
                IconButton(
                  tooltip: 'Quitar línea',
                  icon: const Icon(Icons.close, size: 18),
                  onPressed: () {
                    setState(() {
                      _lines.removeAt(index).dispose();
                    });
                  },
                ),
            ],
          ),
          if (previewText != null) ...[
            const SizedBox(height: 6),
            Text(
              previewText,
              style: theme.textTheme.bodySmall?.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _EditablePurchaseLine {
  String? productId;
  String? presentationId;
  final TextEditingController qtyCtrl;
  final TextEditingController costCtrl;

  _EditablePurchaseLine({
    this.productId,
    this.presentationId,
    String qtyText = '1',
    String costText = '',
  }) : qtyCtrl = TextEditingController(text: qtyText),
       costCtrl = TextEditingController(text: costText);

  void dispose() {
    qtyCtrl.dispose();
    costCtrl.dispose();
  }
}
