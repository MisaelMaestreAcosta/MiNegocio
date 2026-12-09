import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mi_negocio/core/database/app_database.dart';
import 'package:mi_negocio/core/money/money.dart';
import 'package:mi_negocio/features/orders/application/orders_providers.dart';
import 'package:mi_negocio/features/orders/domain/order_models.dart';
import 'package:mi_negocio/features/sales/domain/sale_models.dart';

/// Checkout dialog to deliver an order and record its linked sale once (CA06).
class DeliverOrderDialog extends ConsumerStatefulWidget {
  const DeliverOrderDialog({super.key, required this.order});

  final OrderSummary order;

  @override
  ConsumerState<DeliverOrderDialog> createState() => _DeliverOrderDialogState();
}

class _DeliverOrderDialogState extends ConsumerState<DeliverOrderDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _priceCtrl;
  late final TextEditingController _cashReceivedCtrl;
  late final TextEditingController _cashPortionCtrl;
  late final TextEditingController _nequiPortionCtrl;
  late final TextEditingController _notesCtrl;

  late String _deliveryDate;
  SalePaymentMethod _paymentMethod = SalePaymentMethod.cash;
  bool _saving = false;
  String? _errorText;

  @override
  void initState() {
    super.initState();
    final initialPesos = widget.order.agreedPriceCop4 != null
        ? Money.fromCop4(widget.order.agreedPriceCop4!).toRoundedPesos()
        : null;
    _priceCtrl = TextEditingController(
      text: initialPesos?.toString() ?? '',
    );
    _cashReceivedCtrl = TextEditingController(
      text: initialPesos?.toString() ?? '',
    );
    _cashPortionCtrl = TextEditingController();
    _nequiPortionCtrl = TextEditingController();
    _notesCtrl = TextEditingController();
    _deliveryDate = formatIsoDate(DateTime.now());
  }

  @override
  void dispose() {
    _priceCtrl.dispose();
    _cashReceivedCtrl.dispose();
    _cashPortionCtrl.dispose();
    _nequiPortionCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  int _parsePesosOrZero(String raw) => int.tryParse(raw.trim()) ?? 0;

  Future<void> _pickDeliveryDate() async {
    final now = DateTime.now();
    final initial = DateTime.tryParse(_deliveryDate) ?? now;
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(2024),
      lastDate: DateTime(2035),
    );
    if (picked != null && mounted) {
      setState(() => _deliveryDate = formatIsoDate(picked));
    }
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _saving = true;
      _errorText = null;
    });

    try {
      final pricePesos = int.parse(_priceCtrl.text.trim());
      final finalPriceCop4 = Money.fromPesos(pricePesos).cop4;

      int? cashReceivedCop4;
      int? cashPortionCop4;
      int? nequiPortionCop4;

      switch (_paymentMethod) {
        case SalePaymentMethod.cash:
          final receivedPesos = _parsePesosOrZero(_cashReceivedCtrl.text);
          cashReceivedCop4 = Money.fromPesos(
            receivedPesos > 0 ? receivedPesos : pricePesos,
          ).cop4;
        case SalePaymentMethod.nequi:
          break;
        case SalePaymentMethod.mixed:
          cashPortionCop4 = Money.fromPesos(
            _parsePesosOrZero(_cashPortionCtrl.text),
          ).cop4;
          nequiPortionCop4 = Money.fromPesos(
            _parsePesosOrZero(_nequiPortionCtrl.text),
          ).cop4;
          final cashRecPesos = _parsePesosOrZero(_cashReceivedCtrl.text);
          if (cashPortionCop4 > 0) {
            cashReceivedCop4 = cashRecPesos > 0
                ? Money.fromPesos(cashRecPesos).cop4
                : cashPortionCop4;
          }
      }

      final result = await ref
          .read(ordersRepositoryProvider)
          .deliverAndChargeOrder(
            orderId: widget.order.id,
            deliveryDate: _deliveryDate,
            finalPriceCop4: finalPriceCop4,
            paymentMethod: _paymentMethod,
            cashReceivedCop4: cashReceivedCop4,
            cashPortionCop4: cashPortionCop4,
            nequiPortionCop4: nequiPortionCop4,
            notes: _notesCtrl.text,
          );

      if (mounted) {
        Navigator.of(context).pop(result);
      }
    } catch (error) {
      if (mounted) {
        setState(() {
          _saving = false;
          _errorText = error.toString();
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final totalPesos = _parsePesosOrZero(_priceCtrl.text);
    final receivedPesos = _parsePesosOrZero(_cashReceivedCtrl.text);
    final cashPortionPesos = _paymentMethod == SalePaymentMethod.mixed
        ? _parsePesosOrZero(_cashPortionCtrl.text)
        : totalPesos;
    final changePesos =
        _paymentMethod != SalePaymentMethod.nequi &&
            receivedPesos > cashPortionPesos
        ? receivedPesos - cashPortionPesos
        : 0;

    return AlertDialog(
      title: const Text('Entregar y cobrar encargo'),
      content: SizedBox(
        width: 500,
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  widget.order.description,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (widget.order.customerName != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    'Cliente: ${widget.order.customerName}',
                    style: theme.textTheme.bodySmall,
                  ),
                ],
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _priceCtrl,
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        onChanged: (_) => setState(() {}),
                        decoration: const InputDecoration(
                          labelText: 'Valor final a cobrar (COP) *',
                          prefixText: r'$ ',
                          border: OutlineInputBorder(),
                        ),
                        validator: (value) {
                          final parsed = int.tryParse(value?.trim() ?? '');
                          if (parsed == null || parsed <= 0) {
                            return 'Ingresa un valor mayor a cero.';
                          }
                          return null;
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: InputDecorator(
                        decoration: const InputDecoration(
                          labelText: 'Fecha de entrega',
                          border: OutlineInputBorder(),
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                        ),
                        child: Row(
                          children: [
                            Expanded(child: Text(_deliveryDate)),
                            IconButton(
                              tooltip: 'Cambiar fecha',
                              onPressed: _pickDeliveryDate,
                              icon: const Icon(
                                Icons.calendar_today_outlined,
                                size: 18,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                SegmentedButton<SalePaymentMethod>(
                  segments: const [
                    ButtonSegment<SalePaymentMethod>(
                      value: SalePaymentMethod.cash,
                      label: Text('Efectivo'),
                      icon: Icon(Icons.payments_outlined, size: 18),
                    ),
                    ButtonSegment<SalePaymentMethod>(
                      value: SalePaymentMethod.nequi,
                      label: Text('Nequi'),
                      icon: Icon(Icons.phone_android_outlined, size: 18),
                    ),
                    ButtonSegment<SalePaymentMethod>(
                      value: SalePaymentMethod.mixed,
                      label: Text('Mixto'),
                      icon: Icon(Icons.call_split, size: 18),
                    ),
                  ],
                  selected: {_paymentMethod},
                  onSelectionChanged: (selection) {
                    setState(() => _paymentMethod = selection.first);
                  },
                ),
                const SizedBox(height: 14),
                if (_paymentMethod == SalePaymentMethod.mixed) ...[
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: _cashPortionCtrl,
                          keyboardType: TextInputType.number,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                          ],
                          onChanged: (_) => setState(() {}),
                          decoration: const InputDecoration(
                            labelText: 'Parte en efectivo *',
                            prefixText: r'$ ',
                            border: OutlineInputBorder(),
                          ),
                          validator: (value) {
                            final cash = _parsePesosOrZero(value ?? '');
                            final nequi = _parsePesosOrZero(
                              _nequiPortionCtrl.text,
                            );
                            if (cash + nequi != totalPesos) {
                              return 'Debe sumar $totalPesos con Nequi.';
                            }
                            return null;
                          },
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: TextFormField(
                          controller: _nequiPortionCtrl,
                          keyboardType: TextInputType.number,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                          ],
                          onChanged: (_) => setState(() {}),
                          decoration: const InputDecoration(
                            labelText: 'Parte por Nequi *',
                            prefixText: r'$ ',
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                ],
                if (_paymentMethod != SalePaymentMethod.nequi) ...[
                  TextFormField(
                    controller: _cashReceivedCtrl,
                    keyboardType: TextInputType.number,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    onChanged: (_) => setState(() {}),
                    decoration: InputDecoration(
                      labelText: 'Efectivo recibido',
                      prefixText: r'$ ',
                      helperText: changePesos > 0
                          ? 'Cambio a devolver: ${Money.fromPesos(changePesos).formatCop()}'
                          : null,
                      border: const OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 14),
                ],
                TextFormField(
                  controller: _notesCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Observación de entrega (opcional)',
                    border: OutlineInputBorder(),
                  ),
                ),
                if (_errorText != null) ...[
                  const SizedBox(height: 12),
                  Text(
                    _errorText!,
                    style: TextStyle(color: theme.colorScheme.error),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _saving ? null : () => Navigator.of(context).pop(null),
          child: const Text('Cancelar'),
        ),
        FilledButton.icon(
          onPressed: _saving ? null : _submit,
          icon: const Icon(Icons.check_circle_outline, size: 18),
          label: const Text('Confirmar entrega y cobro'),
        ),
      ],
    );
  }
}
