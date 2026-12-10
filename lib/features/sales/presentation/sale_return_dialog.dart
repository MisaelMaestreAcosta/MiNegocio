import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mi_negocio/core/database/app_database.dart';
import 'package:mi_negocio/core/money/money.dart';
import 'package:mi_negocio/core/quantity/quantity.dart';
import 'package:mi_negocio/features/sales/application/sales_providers.dart';
import 'package:mi_negocio/features/sales/domain/sale_calculator.dart';
import 'package:mi_negocio/features/sales/domain/sale_models.dart';
import 'package:uuid/uuid.dart';

/// Modal dialog to record a return or exchange respecting stock condition (RN03 / CA05).
class SaleReturnDialog extends ConsumerStatefulWidget {
  final SaleSummary saleSummary;

  const SaleReturnDialog({super.key, required this.saleSummary});

  @override
  ConsumerState<SaleReturnDialog> createState() => _SaleReturnDialogState();
}

class _SaleReturnDialogState extends ConsumerState<SaleReturnDialog> {
  // Generated once per dialog session to guarantee idempotency on retries (CA05).
  final String _operationKey = 'return-${const Uuid().v7()}';

  final _reasonCtrl = TextEditingController();
  final Map<String, _EditableReturnLine> _editableLines = {};

  ReturnType _returnType = ReturnType.refund;
  RefundMethod _refundMethod = RefundMethod.cash;
  bool _isSaving = false;
  String? _errorText;

  @override
  void initState() {
    super.initState();
    for (final item in widget.saleSummary.items) {
      final remainingMilli = widget.saleSummary
          .remainingReturnableQty(item.id)
          .milli;
      if (remainingMilli > 0) {
        _editableLines[item.id] = _EditableReturnLine(
          item: item,
          maxReturnableMilli: remainingMilli,
        );
      }
    }
  }

  @override
  void dispose() {
    _reasonCtrl.dispose();
    for (final line in _editableLines.values) {
      line.dispose();
    }
    super.dispose();
  }

  int _computeTotalRefundCop4() {
    var total = 0;
    for (final line in _editableLines.values) {
      if (!line.selected) continue;
      final qty = Quantity.tryParse(line.qtyCtrl.text);
      if (qty == null || !qty.isPositive) continue;
      total += SaleCalculator.computeLineSubtotalCop4(
        quantityMilli: qty.milli,
        unitPriceCop4: line.item.unitPriceCop4,
      );
    }
    return total;
  }

  Future<void> _submit() async {
    final reason = _reasonCtrl.text.trim();
    if (reason.isEmpty) {
      setState(() => _errorText = 'Ingresa el motivo de la devolución o cambio.');
      return;
    }

    final drafts = <ReturnLineDraft>[];
    for (final line in _editableLines.values) {
      if (!line.selected) continue;
      final qty = Quantity.tryParse(line.qtyCtrl.text);
      if (qty == null || !qty.isPositive) {
        setState(
          () => _errorText =
              'Cantidad inválida para "${line.item.itemNameSnapshot}".',
        );
        return;
      }
      if (qty.milli > line.maxReturnableMilli) {
        setState(
          () => _errorText =
              'La cantidad supera lo disponible para devolver en "${line.item.itemNameSnapshot}".',
        );
        return;
      }
      final refundLineCop4 = SaleCalculator.computeLineSubtotalCop4(
        quantityMilli: qty.milli,
        unitPriceCop4: line.item.unitPriceCop4,
      );
      drafts.add(
        ReturnLineDraft(
          originalSaleItemId: line.item.id,
          quantityReturnedMilli: qty.milli,
          itemCondition: line.condition,
          refundLineCop4: refundLineCop4,
        ),
      );
    }

    if (drafts.isEmpty) {
      setState(
        () => _errorText = 'Selecciona al menos un artículo para devolver.',
      );
      return;
    }

    setState(() {
      _isSaving = true;
      _errorText = null;
    });

    try {
      final result = await ref
          .read(salesRepositoryProvider)
          .recordReturn(
            operationKey: _operationKey,
            originalSaleId: widget.saleSummary.sale.id,
            returnDate: formatIsoDate(DateTime.now()),
            returnType: _returnType,
            refundMethod: _refundMethod,
            lines: drafts,
            reason: reason,
          );
      if (mounted) {
        Navigator.of(context).pop(result);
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
    final totalRefund = Money.fromCop4(_computeTotalRefundCop4());

    return AlertDialog(
      title: Text(
        'Devolución o cambio · ${widget.saleSummary.sale.receiptNumber}',
      ),
      content: SizedBox(
        width: 640,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (_editableLines.isEmpty)
                const Text('Todos los artículos de esta venta ya fueron devueltos.')
              else ...[
                for (final entry in _editableLines.values)
                  Container(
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
                            Checkbox(
                              value: entry.selected,
                              onChanged: (v) {
                                setState(() => entry.selected = v ?? false);
                              },
                            ),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    entry.item.itemNameSnapshot,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  Text(
                                    'Máx. devolvible: ${Quantity.fromMilli(entry.maxReturnableMilli).format()} · Precio: ${Money.fromCop4(entry.item.unitPriceCop4).formatCop()}',
                                    style: theme.textTheme.bodySmall,
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(
                              width: 95,
                              child: TextField(
                                controller: entry.qtyCtrl,
                                enabled: entry.selected,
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
                          ],
                        ),
                        if (entry.selected &&
                            entry.item.lineType ==
                                SaleLineType.product.dbValue) ...[
                          const SizedBox(height: 8),
                          SegmentedButton<ReturnedItemCondition>(
                            segments: const [
                              ButtonSegment(
                                value: ReturnedItemCondition.resellable,
                                label: Text('Buen estado (reingresa a stock)'),
                              ),
                              ButtonSegment(
                                value: ReturnedItemCondition.damaged,
                                label: Text('Dañado (no reingresa)'),
                              ),
                            ],
                            selected: {entry.condition},
                            onSelectionChanged: (v) {
                              setState(() => entry.condition = v.first);
                            },
                          ),
                        ],
                      ],
                    ),
                  ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: DropdownButtonFormField<ReturnType>(
                        initialValue: _returnType,
                        decoration: const InputDecoration(
                          labelText: 'Tipo de corrección',
                          border: OutlineInputBorder(),
                        ),
                        items: const [
                          DropdownMenuItem(
                            value: ReturnType.refund,
                            child: Text('Devolución de dinero'),
                          ),
                          DropdownMenuItem(
                            value: ReturnType.exchange,
                            child: Text('Cambio por otro producto'),
                          ),
                        ],
                        onChanged: (v) {
                          if (v == null) return;
                          setState(() {
                            _returnType = v;
                            if (v == ReturnType.exchange) {
                              _refundMethod = RefundMethod.exchangeCredit;
                            } else if (_refundMethod ==
                                RefundMethod.exchangeCredit) {
                              _refundMethod = RefundMethod.cash;
                            }
                          });
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: DropdownButtonFormField<RefundMethod>(
                        initialValue: _refundMethod,
                        decoration: const InputDecoration(
                          labelText: 'Medio de ajuste',
                          border: OutlineInputBorder(),
                        ),
                        items: const [
                          DropdownMenuItem(
                            value: RefundMethod.cash,
                            child: Text('Reembolso en efectivo'),
                          ),
                          DropdownMenuItem(
                            value: RefundMethod.nequi,
                            child: Text('Reembolso por Nequi'),
                          ),
                          DropdownMenuItem(
                            value: RefundMethod.exchangeCredit,
                            child: Text('Saldo para cambio'),
                          ),
                        ],
                        onChanged: (v) {
                          if (v != null) setState(() => _refundMethod = v);
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _reasonCtrl,
                  maxLines: 2,
                  decoration: const InputDecoration(
                    labelText: 'Motivo obligatorio *',
                    hintText: 'Ej. Cuaderno con hojas rasgadas / cambio de color',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Valor de la devolución: ${totalRefund.formatCop()}',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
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
      ),
      actions: [
        TextButton(
          onPressed: _isSaving ? null : () => Navigator.of(context).pop(null),
          child: const Text('Cancelar'),
        ),
        if (_editableLines.isNotEmpty)
          FilledButton(
            onPressed: _isSaving ? null : _submit,
            child: Text(_isSaving ? 'Guardando...' : 'Confirmar devolución'),
          ),
      ],
    );
  }
}

class _EditableReturnLine {
  final SaleItem item;
  final int maxReturnableMilli;
  final TextEditingController qtyCtrl;
  bool selected = true;
  ReturnedItemCondition condition = ReturnedItemCondition.resellable;

  _EditableReturnLine({
    required this.item,
    required this.maxReturnableMilli,
  }) : qtyCtrl = TextEditingController(
         text: Quantity.fromMilli(maxReturnableMilli).format(),
       );

  void dispose() => qtyCtrl.dispose();
}
