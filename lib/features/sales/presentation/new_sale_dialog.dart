import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mi_negocio/core/database/app_database.dart';
import 'package:mi_negocio/core/money/money.dart';
import 'package:mi_negocio/core/quantity/quantity.dart';
import 'package:mi_negocio/core/theme/app_theme.dart';
import 'package:mi_negocio/features/daily_closure/application/daily_closure_providers.dart';
import 'package:mi_negocio/features/daily_closure/domain/daily_closure_models.dart';
import 'package:mi_negocio/features/inventory/application/inventory_providers.dart';
import 'package:mi_negocio/features/inventory/domain/inventory_models.dart';
import 'package:mi_negocio/features/sales/application/sales_providers.dart';
import 'package:mi_negocio/features/sales/domain/sale_calculator.dart';
import 'package:mi_negocio/features/sales/domain/sale_models.dart';
import 'package:uuid/uuid.dart';

/// Guided 2-step counter checkout + receipt confirmation matching the Figma prototype.
class NewSaleDialog extends ConsumerStatefulWidget {
  final String saleDate;

  const NewSaleDialog({super.key, required this.saleDate});

  @override
  ConsumerState<NewSaleDialog> createState() => _NewSaleDialogState();
}

class _NewSaleDialogState extends ConsumerState<NewSaleDialog> {
  String _operationKey = 'sale-${const Uuid().v7()}';

  final _searchCtrl = TextEditingController();
  final _cashReceivedCtrl = TextEditingController();
  final _mixedCashCtrl = TextEditingController(text: '0');
  final _mixedNequiCtrl = TextEditingController(text: '0');

  final List<_CartLine> _cart = [];
  int _step = 1; // 1 = select items, 2 = review & collect payment, 3 = confirmed
  SalePaymentMethod _paymentMethod = SalePaymentMethod.cash;
  SaleClosureInclusion _closureInclusion =
      SaleClosureInclusion.includedInDeclared;
  RecordSaleResult? _confirmedResult;
  bool _isSaving = false;
  String? _errorText;

  @override
  void dispose() {
    _searchCtrl.dispose();
    _cashReceivedCtrl.dispose();
    _mixedCashCtrl.dispose();
    _mixedNequiCtrl.dispose();
    for (final item in _cart) {
      item.dispose();
    }
    super.dispose();
  }

  int? _parsePesosCop4(String raw) {
    final clean = raw.trim().replaceAll('.', '').replaceAll(',', '');
    if (clean.isEmpty) return null;
    final val = int.tryParse(clean);
    if (val == null || val < 0) return null;
    return Money.fromPesos(val).cop4;
  }

  int _computeTotalCop4() {
    var total = 0;
    for (final line in _cart) {
      final qty = Quantity.tryParse(line.qtyCtrl.text);
      final priceCop4 = _parsePesosCop4(line.priceCtrl.text);
      if (qty == null || !qty.isPositive || priceCop4 == null) continue;
      total += SaleCalculator.computeLineSubtotalCop4(
        quantityMilli: qty.milli,
        unitPriceCop4: priceCop4,
      );
    }
    return total;
  }

  void _addProductToCart(ProductSummary summary) {
    final existing = _cart
        .where(
          (c) =>
              c.lineType == SaleLineType.product &&
              c.productId == summary.product.id,
        )
        .firstOrNull;

    setState(() {
      _errorText = null;
      if (existing != null) {
        final current = Quantity.tryParse(existing.qtyCtrl.text) ?? Quantity.zero;
        existing.qtyCtrl.text = (current + const Quantity.fromUnits(1)).format();
      } else {
        _cart.add(
          _CartLine(
            lineType: SaleLineType.product,
            productId: summary.product.id,
            itemName: summary.displayName,
            qtyText: '1',
            priceText: summary.salePrice.toRoundedPesos().toString(),
            priceEditable: false,
          ),
        );
      }
    });
  }

  void _addServiceToCart(ServiceDefinition service) {
    setState(() {
      _errorText = null;
      _cart.add(
        _CartLine(
          lineType: SaleLineType.service,
          serviceId: service.id,
          itemName: service.name,
          qtyText: '1',
          priceText: service.defaultPriceCop4 == null
              ? ''
              : Money.fromCop4(service.defaultPriceCop4!)
                    .toRoundedPesos()
                    .toString(),
          priceEditable: true,
        ),
      );
    });
  }

  List<SaleLineDraft>? _buildValidatedLines() {
    if (_cart.isEmpty) {
      setState(
        () => _errorText = 'Agrega al menos un producto o servicio para continuar.',
      );
      return null;
    }

    final drafts = <SaleLineDraft>[];
    for (final line in _cart) {
      final qty = Quantity.tryParse(line.qtyCtrl.text);
      if (qty == null || !qty.isPositive) {
        setState(
          () => _errorText = 'Cantidad inválida en "${line.itemName}".',
        );
        return null;
      }
      final priceCop4 = _parsePesosCop4(line.priceCtrl.text);
      if (priceCop4 == null) {
        setState(
          () => _errorText = 'Ingresa un precio válido para "${line.itemName}".',
        );
        return null;
      }
      drafts.add(
        SaleLineDraft(
          lineType: line.lineType,
          productId: line.productId,
          serviceId: line.serviceId,
          itemName: line.itemName,
          quantityMilli: qty.milli,
          unitPriceCop4: priceCop4,
        ),
      );
    }
    return drafts;
  }

  void _goToPaymentStep() {
    final drafts = _buildValidatedLines();
    if (drafts == null) return;

    final totalPesos = Money.fromCop4(_computeTotalCop4()).toRoundedPesos();
    setState(() {
      _errorText = null;
      if (_cashReceivedCtrl.text.trim().isEmpty) {
        _cashReceivedCtrl.text = totalPesos.toString();
      }
      _mixedCashCtrl.text = totalPesos.toString();
      _mixedNequiCtrl.text = '0';
      _step = 2;
    });
  }

  Future<void> _confirmSale() async {
    final drafts = _buildValidatedLines();
    if (drafts == null) return;

    final totalCop4 = _computeTotalCop4();
    int? cashReceivedCop4;
    int? cashPortionCop4;
    int? nequiPortionCop4;

    if (_paymentMethod == SalePaymentMethod.cash) {
      cashReceivedCop4 = _parsePesosCop4(_cashReceivedCtrl.text) ?? totalCop4;
      if (cashReceivedCop4 < totalCop4) {
        setState(
          () => _errorText =
              'El efectivo recibido debe ser igual o mayor al total.',
        );
        return;
      }
    } else if (_paymentMethod == SalePaymentMethod.mixed) {
      cashPortionCop4 = _parsePesosCop4(_mixedCashCtrl.text) ?? 0;
      nequiPortionCop4 = _parsePesosCop4(_mixedNequiCtrl.text) ?? 0;
      if (cashPortionCop4 + nequiPortionCop4 != totalCop4) {
        setState(
          () => _errorText =
              'La suma de efectivo y Nequi debe ser igual a ${Money.fromCop4(totalCop4).formatCop()}.',
        );
        return;
      }
      if (cashPortionCop4 > 0) {
        cashReceivedCop4 =
            _parsePesosCop4(_cashReceivedCtrl.text) ?? cashPortionCop4;
        if (cashReceivedCop4 < cashPortionCop4) {
          setState(
            () => _errorText =
                'El efectivo recibido debe cubrir la parte en efectivo.',
          );
          return;
        }
      }
    }

    setState(() {
      _isSaving = true;
      _errorText = null;
    });

    try {
      final result = await ref
          .read(salesRepositoryProvider)
          .recordSale(
            operationKey: _operationKey,
            saleDate: widget.saleDate,
            lines: drafts,
            paymentMethod: _paymentMethod,
            cashReceivedCop4: cashReceivedCop4,
            cashPortionCop4: cashPortionCop4,
            nequiPortionCop4: nequiPortionCop4,
            closureInclusion: _closureInclusion,
          );
      setState(() {
        _isSaving = false;
        _confirmedResult = result;
        _step = 3;
      });
    } catch (e) {
      setState(() {
        _isSaving = false;
        _errorText = e.toString().replaceFirst('Invalid argument(s): ', '');
      });
    }
  }

  void _resetForAnotherSale() {
    setState(() {
      for (final item in _cart) {
        item.dispose();
      }
      _cart.clear();
      _operationKey = 'sale-${const Uuid().v7()}';
      _searchCtrl.clear();
      _cashReceivedCtrl.clear();
      _mixedCashCtrl.text = '0';
      _mixedNequiCtrl.text = '0';
      _paymentMethod = SalePaymentMethod.cash;
      _confirmedResult = null;
      _errorText = null;
      _step = 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return AlertDialog(
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            _step == 1
                ? 'Nueva venta'
                : (_step == 2 ? 'Cobrar venta' : 'Venta registrada'),
          ),
          _StepPill(
            text: _step == 1
                ? 'Paso 1 de 2'
                : (_step == 2 ? 'Paso 2 de 2' : 'Cobro confirmado'),
            confirmed: _step == 3,
          ),
        ],
      ),
      content: SizedBox(
        width: _step == 1 ? 840 : 540,
        child: _step == 1
            ? _buildStepOne(context, isDark)
            : (_step == 2
                  ? _buildStepTwo(context, isDark)
                  : _buildStepThree(context)),
      ),
      actions: _buildActions(context),
    );
  }

  Widget _buildStepOne(BuildContext context, bool isDark) {
    final theme = Theme.of(context);
    final products =
        ref.watch(productSummariesProvider).valueOrNull ?? const [];
    final services = ref.watch(activeServicesProvider).valueOrNull ?? const [];

    final query = _searchCtrl.text.trim().toLowerCase();
    final filteredProducts = products
        .where(
          (p) =>
              query.isEmpty ||
              p.displayName.toLowerCase().contains(query) ||
              (p.categoryName ?? '').toLowerCase().contains(query),
        )
        .take(15)
        .toList();
    final filteredServices = services
        .where((s) => query.isEmpty || s.name.toLowerCase().contains(query))
        .toList();

    final totalCop4 = _computeTotalCop4();

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Elige productos o servicios para agregar a la venta de mostrador.',
          style: theme.textTheme.bodySmall,
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 360,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Left catalog & service picker
              Expanded(
                flex: 5,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    TextField(
                      controller: _searchCtrl,
                      decoration: const InputDecoration(
                        isDense: true,
                        prefixIcon: Icon(Icons.search, size: 19),
                        hintText: 'Buscar producto o servicio...',
                        border: OutlineInputBorder(),
                      ),
                      onChanged: (_) => setState(() {}),
                    ),
                    const SizedBox(height: 10),
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: theme.dividerColor),
                        ),
                        child: ListView(
                          children: [
                            if (filteredServices.isNotEmpty) ...[
                              Padding(
                                padding: const EdgeInsets.fromLTRB(
                                  12,
                                  10,
                                  12,
                                  4,
                                ),
                                child: Text(
                                  'SERVICIOS',
                                  style: theme.textTheme.labelSmall?.copyWith(
                                    color: AppColors.primary,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              for (final s in filteredServices)
                                ListTile(
                                  dense: true,
                                  leading: const Icon(
                                    Icons.print_outlined,
                                    size: 18,
                                  ),
                                  title: Text(s.name),
                                  subtitle: Text(
                                    s.defaultPriceCop4 == null
                                        ? 'Tarifa variable'
                                        : Money.fromCop4(
                                            s.defaultPriceCop4!,
                                          ).formatCop(),
                                  ),
                                  trailing: const Icon(
                                    Icons.add_circle_outline,
                                    size: 19,
                                  ),
                                  onTap: () => _addServiceToCart(s),
                                ),
                            ],
                            Padding(
                              padding: const EdgeInsets.fromLTRB(12, 10, 12, 4),
                              child: Text(
                                'PRODUCTOS',
                                style: theme.textTheme.labelSmall?.copyWith(
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            if (filteredProducts.isEmpty)
                              const Padding(
                                padding: EdgeInsets.all(14),
                                child: Text('No se encontraron productos.'),
                              )
                            else
                              for (final p in filteredProducts)
                                ListTile(
                                  dense: true,
                                  title: Text(p.displayName),
                                  subtitle: Text(
                                    'Stock: ${p.currentStock.format()} ${p.product.baseUnit}',
                                  ),
                                  trailing: Text(
                                    p.salePrice.formatCop(),
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  onTap: () => _addProductToCart(p),
                                ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 16),
              // Right cart items
              Expanded(
                flex: 6,
                child: Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: isDark
                        ? AppColors.darkCanvas
                        : AppColors.lightCanvas,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: theme.dividerColor),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        'Artículos en la venta (${_cart.length})',
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Expanded(
                        child: _cart.isEmpty
                            ? const Center(
                                child: Text(
                                  'Haz clic en un producto o servicio para agregarlo.',
                                ),
                              )
                            : ListView.separated(
                                itemCount: _cart.length,
                                separatorBuilder: (_, _) =>
                                    const Divider(height: 12),
                                itemBuilder: (_, idx) {
                                  final item = _cart[idx];
                                  final qty = Quantity.tryParse(
                                    item.qtyCtrl.text,
                                  );
                                  final priceCop4 = _parsePesosCop4(
                                    item.priceCtrl.text,
                                  );
                                  final subtotalText =
                                      (qty != null &&
                                          qty.isPositive &&
                                          priceCop4 != null)
                                      ? Money.fromCop4(
                                          SaleCalculator.computeLineSubtotalCop4(
                                            quantityMilli: qty.milli,
                                            unitPriceCop4: priceCop4,
                                          ),
                                        ).formatCop()
                                      : '—';

                                  return Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          item.itemName,
                                          style: const TextStyle(
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                      SizedBox(
                                        width: 68,
                                        child: TextField(
                                          controller: item.qtyCtrl,
                                          keyboardType:
                                              const TextInputType.numberWithOptions(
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
                                      const SizedBox(width: 8),
                                      SizedBox(
                                        width: 96,
                                        child: TextField(
                                          controller: item.priceCtrl,
                                          readOnly: !item.priceEditable,
                                          keyboardType: TextInputType.number,
                                          decoration: const InputDecoration(
                                            labelText: 'Precio',
                                            isDense: true,
                                            border: OutlineInputBorder(),
                                          ),
                                          onChanged: (_) => setState(() {}),
                                        ),
                                      ),
                                      const SizedBox(width: 10),
                                      SizedBox(
                                        width: 86,
                                        child: Text(
                                          subtotalText,
                                          textAlign: TextAlign.right,
                                          style: const TextStyle(
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                      IconButton(
                                        icon: const Icon(Icons.close, size: 18),
                                        onPressed: () {
                                          setState(() {
                                            _cart.removeAt(idx).dispose();
                                          });
                                        },
                                      ),
                                    ],
                                  );
                                },
                              ),
                      ),
                      const Divider(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Total de la venta',
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Text(
                            Money.fromCop4(totalCop4).formatCop(),
                            style: theme.textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                              color: AppColors.primary,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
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
    );
  }

  Widget _buildStepTwo(BuildContext context, bool isDark) {
    final theme = Theme.of(context);
    final totalCop4 = _computeTotalCop4();
    final cashDueCop4 = switch (_paymentMethod) {
      SalePaymentMethod.cash => totalCop4,
      SalePaymentMethod.nequi => 0,
      SalePaymentMethod.mixed => _parsePesosCop4(_mixedCashCtrl.text) ?? 0,
    };
    final cashReceivedCop4 = _parsePesosCop4(_cashReceivedCtrl.text);
    final changeCop4 =
        (cashDueCop4 > 0 &&
            cashReceivedCop4 != null &&
            cashReceivedCop4 >= cashDueCop4)
        ? cashReceivedCop4 - cashDueCop4
        : null;

    return SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final item in _cart)
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('${item.qtyCtrl.text} × ${item.itemName}'),
                  Text(
                    Money.fromCop4(
                      SaleCalculator.computeLineSubtotalCop4(
                        quantityMilli:
                            (Quantity.tryParse(item.qtyCtrl.text) ??
                                    const Quantity.fromUnits(1))
                                .milli,
                        unitPriceCop4: _parsePesosCop4(item.priceCtrl.text) ?? 0,
                      ),
                    ).formatCop(),
                  ),
                ],
              ),
            ),
          const Divider(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Total de la venta',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                Money.fromCop4(totalCop4).formatCop(),
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          SegmentedButton<SalePaymentMethod>(
            segments: const [
              ButtonSegment(
                value: SalePaymentMethod.cash,
                label: Text('Efectivo'),
              ),
              ButtonSegment(
                value: SalePaymentMethod.nequi,
                label: Text('Nequi'),
              ),
              ButtonSegment(
                value: SalePaymentMethod.mixed,
                label: Text('Mixto'),
              ),
            ],
            selected: {_paymentMethod},
            onSelectionChanged: (v) {
              setState(() {
                _paymentMethod = v.first;
                _errorText = null;
              });
            },
          ),
          if (_paymentMethod == SalePaymentMethod.mixed) ...[
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _mixedCashCtrl,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Parte en efectivo (COP)',
                      border: OutlineInputBorder(),
                    ),
                    onChanged: (_) => setState(() {}),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextField(
                    controller: _mixedNequiCtrl,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Parte por Nequi (COP)',
                      border: OutlineInputBorder(),
                    ),
                    onChanged: (_) => setState(() {}),
                  ),
                ),
              ],
            ),
          ],
          if (cashDueCop4 > 0) ...[
            const SizedBox(height: 14),
            TextField(
              controller: _cashReceivedCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Efectivo recibido (COP)',
                border: OutlineInputBorder(),
              ),
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              decoration: BoxDecoration(
                color: isDark
                    ? const Color(0xFF143322)
                    : const Color(0xFFDCFCE7),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Cambio para el cliente',
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      color: isDark
                          ? const Color(0xFF86EFAC)
                          : const Color(0xFF166534),
                    ),
                  ),
                  Text(
                    changeCop4 == null
                        ? 'Efectivo insuficiente'
                        : Money.fromCop4(changeCop4).formatCop(),
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: changeCop4 == null
                          ? theme.colorScheme.error
                          : (isDark
                                ? const Color(0xFF86EFAC)
                                : const Color(0xFF166534)),
                    ),
                  ),
                ],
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
          if (ref
                  .watch(dailyReconciliationProvider(widget.saleDate))
                  .valueOrNull
                  ?.declarationScope ==
              DeclarationScope.totalDaySales) ...[
            const SizedBox(height: 14),
            DropdownButtonFormField<SaleClosureInclusion>(
              initialValue: _closureInclusion,
              decoration: const InputDecoration(
                labelText: 'Relación con el cierre del día',
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(
                  value: SaleClosureInclusion.includedInDeclared,
                  child: Text('Ya incluida en el total declarado del cierre'),
                ),
                DropdownMenuItem(
                  value: SaleClosureInclusion.additionalToDeclared,
                  child: Text('Venta adicional fuera del total declarado'),
                ),
              ],
              onChanged: (v) {
                if (v != null) setState(() => _closureInclusion = v);
              },
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildStepThree(BuildContext context) {
    final theme = Theme.of(context);
    final res = _confirmedResult!;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Comprobante ${res.receiptNumber}',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 12),
        for (final item in _cart)
          Text('• ${item.qtyCtrl.text} × ${item.itemName}'),
        const Divider(height: 22),
        _SummaryRow(
          label: 'Total cobrado',
          value: Money.fromCop4(res.grossTotalCop4).formatCop(),
          bold: true,
        ),
        if (res.cashReceivedCop4 != null) ...[
          const SizedBox(height: 6),
          _SummaryRow(
            label: 'Efectivo recibido',
            value: Money.fromCop4(res.cashReceivedCop4!).formatCop(),
          ),
          const SizedBox(height: 6),
          _SummaryRow(
            label: 'Cambio entregado',
            value: Money.fromCop4(res.changeGivenCop4).formatCop(),
          ),
        ],
      ],
    );
  }

  List<Widget> _buildActions(BuildContext context) {
    if (_step == 1) {
      return [
        TextButton(
          onPressed: () => Navigator.of(context).pop(null),
          child: const Text('Cancelar'),
        ),
        FilledButton.icon(
          onPressed: _goToPaymentStep,
          icon: const Icon(Icons.arrow_forward, size: 18),
          iconAlignment: IconAlignment.end,
          label: const Text('Continuar al cobro'),
        ),
      ];
    }

    if (_step == 2) {
      return [
        TextButton(
          onPressed: _isSaving
              ? null
              : () => setState(() {
                  _errorText = null;
                  _step = 1;
                }),
          child: const Text('Volver a artículos'),
        ),
        FilledButton.icon(
          onPressed: _isSaving ? null : _confirmSale,
          icon: const Icon(Icons.arrow_forward, size: 18),
          iconAlignment: IconAlignment.end,
          label: Text(_isSaving ? 'Guardando...' : 'Confirmar cobro'),
        ),
      ];
    }

    return [
      TextButton(
        onPressed: _resetForAnotherSale,
        child: const Text('Nueva venta'),
      ),
      OutlinedButton.icon(
        onPressed: () {
          Navigator.of(context).pop(_confirmedResult);
          context.go('/cash');
        },
        icon: const Icon(Icons.arrow_forward, size: 16),
        iconAlignment: IconAlignment.end,
        label: const Text('Ver caja'),
      ),
      FilledButton(
        onPressed: () => Navigator.of(context).pop(_confirmedResult),
        child: const Text('Cerrar'),
      ),
    ];
  }
}

class _StepPill extends StatelessWidget {
  final String text;
  final bool confirmed;

  const _StepPill({required this.text, this.confirmed = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      decoration: BoxDecoration(
        color: confirmed ? const Color(0xFFDCFCE7) : AppColors.primarySoft,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          color: confirmed ? const Color(0xFF166534) : AppColors.primary,
        ),
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;
  final bool bold;

  const _SummaryRow({
    required this.label,
    required this.value,
    this.bold = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: theme.textTheme.bodyMedium),
        Text(
          value,
          style: theme.textTheme.bodyMedium?.copyWith(
            fontWeight: bold ? FontWeight.w700 : FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

class _CartLine {
  final SaleLineType lineType;
  final String? productId;
  final String? serviceId;
  final String itemName;
  final TextEditingController qtyCtrl;
  final TextEditingController priceCtrl;
  final bool priceEditable;

  _CartLine({
    required this.lineType,
    this.productId,
    this.serviceId,
    required this.itemName,
    required String qtyText,
    required String priceText,
    required this.priceEditable,
  }) : qtyCtrl = TextEditingController(text: qtyText),
       priceCtrl = TextEditingController(text: priceText);

  void dispose() {
    qtyCtrl.dispose();
    priceCtrl.dispose();
  }
}
