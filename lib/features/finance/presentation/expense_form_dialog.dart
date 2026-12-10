import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mi_negocio/core/database/app_database.dart';
import 'package:mi_negocio/core/money/money.dart';
import 'package:mi_negocio/core/theme/app_theme.dart';
import 'package:mi_negocio/features/finance/application/finance_providers.dart';
import 'package:mi_negocio/features/finance/domain/expense_allocation_calculator.dart';
import 'package:mi_negocio/features/finance/domain/finance_models.dart';
import 'package:uuid/uuid.dart';

/// Modal form to register a business or shared household/store expense (RN05 / CA07).
class ExpenseFormDialog extends ConsumerStatefulWidget {
  final ExpenseSummary? existingForAllocationEdit;

  const ExpenseFormDialog({super.key, this.existingForAllocationEdit});

  @override
  ConsumerState<ExpenseFormDialog> createState() => _ExpenseFormDialogState();
}

class _ExpenseFormDialogState extends ConsumerState<ExpenseFormDialog> {
  final String _operationKey = 'expense-${const Uuid().v7()}';

  late final TextEditingController _dateCtrl;
  late final TextEditingController _descCtrl;
  late final TextEditingController _billCtrl;
  late final TextEditingController _sharePctCtrl;
  late final TextEditingController _basisCtrl;

  String? _selectedCategoryId;
  bool _isPendingAllocation = false;
  bool _absorbedInProductCost = false;
  ExpensePaymentSource _paidFrom = ExpensePaymentSource.cashDrawer;
  bool _isSaving = false;
  String? _errorText;

  bool get _isEditingAllocation => widget.existingForAllocationEdit != null;

  @override
  void initState() {
    super.initState();
    final edit = widget.existingForAllocationEdit;
    _dateCtrl = TextEditingController(
      text: edit?.expense.expenseDate ?? formatIsoDate(DateTime.now()),
    );
    _descCtrl = TextEditingController(text: edit?.expense.description ?? '');
    _billCtrl = TextEditingController(
      text: edit == null ? '' : edit.totalBill.toRoundedPesos().toString(),
    );
    _sharePctCtrl = TextEditingController(
      text: edit?.businessSharePercent == null
          ? '100'
          : edit!.businessSharePercent!.toStringAsFixed(0),
    );
    _basisCtrl = TextEditingController(
      text: edit?.expense.allocationBasis ?? '',
    );

    if (edit != null) {
      _selectedCategoryId = edit.expense.categoryId;
      _isPendingAllocation =
          edit.allocationStatus == ExpenseAllocationStatus.pendingAllocation;
      _absorbedInProductCost =
          edit.allocationStatus ==
          ExpenseAllocationStatus.absorbedInProductCost;
      _paidFrom = edit.paidFrom;
    }
  }

  @override
  void dispose() {
    _dateCtrl.dispose();
    _descCtrl.dispose();
    _billCtrl.dispose();
    _sharePctCtrl.dispose();
    _basisCtrl.dispose();
    super.dispose();
  }

  int? _parsePesosCop4(String raw) {
    final clean = raw.trim().replaceAll('.', '').replaceAll(',', '');
    if (clean.isEmpty) return null;
    final val = int.tryParse(clean);
    if (val == null || val <= 0) return null;
    return Money.fromPesos(val).cop4;
  }

  int? _parseShareBps() {
    if (_isPendingAllocation || _absorbedInProductCost) return null;
    final raw = _sharePctCtrl.text.trim().replaceAll(',', '.');
    if (raw.isEmpty) return null;
    final pct = double.tryParse(raw);
    if (pct == null || pct < 0 || pct > 100) return -1;
    return (pct * 100).round();
  }

  Future<void> _submit() async {
    if (_isEditingAllocation) {
      final shareBps = _parseShareBps();
      if (shareBps == -1) {
        setState(
          () => _errorText = 'El porcentaje comercial debe estar entre 0 y 100.',
        );
        return;
      }
      setState(() {
        _isSaving = true;
        _errorText = null;
      });
      try {
        await ref
            .read(expensesRepositoryProvider)
            .updateExpenseAllocation(
              expenseId: widget.existingForAllocationEdit!.expense.id,
              businessShareBps: shareBps,
              absorbedInProductCost: _absorbedInProductCost,
              allocationBasis: _basisCtrl.text,
            );
        if (mounted) Navigator.of(context).pop(true);
      } catch (e) {
        setState(() {
          _isSaving = false;
          _errorText = e.toString();
        });
      }
      return;
    }

    if (_selectedCategoryId == null) {
      setState(() => _errorText = 'Selecciona una categoría de gasto.');
      return;
    }
    if (!RegExp(r'^\d{4}-\d{2}-\d{2}$').hasMatch(_dateCtrl.text.trim())) {
      setState(() => _errorText = 'Usa formato de fecha AAAA-MM-DD.');
      return;
    }
    if (_descCtrl.text.trim().isEmpty) {
      setState(() => _errorText = 'Describe el gasto.');
      return;
    }
    final billCop4 = _parsePesosCop4(_billCtrl.text);
    if (billCop4 == null) {
      setState(() => _errorText = 'Ingresa un importe total mayor a 0.');
      return;
    }
    final shareBps = _parseShareBps();
    if (shareBps == -1) {
      setState(
        () => _errorText = 'El porcentaje comercial debe estar entre 0 y 100.',
      );
      return;
    }

    setState(() {
      _isSaving = true;
      _errorText = null;
    });

    try {
      await ref
          .read(expensesRepositoryProvider)
          .recordExpense(
            operationKey: _operationKey,
            categoryId: _selectedCategoryId!,
            expenseDate: _dateCtrl.text.trim(),
            description: _descCtrl.text,
            totalBillCop4: billCop4,
            businessShareBps: shareBps,
            absorbedInProductCost: _absorbedInProductCost,
            allocationBasis: _basisCtrl.text,
            paidFrom: _paidFrom,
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
    final isDark = theme.brightness == Brightness.dark;
    final categories =
        ref.watch(expenseCategoriesProvider).valueOrNull ?? const [];

    final billCop4 = _parsePesosCop4(_billCtrl.text);
    final shareBps = _parseShareBps();
    final imputedCop4 =
        (billCop4 != null &&
            !_absorbedInProductCost &&
            shareBps != null &&
            shareBps >= 0)
        ? ExpenseAllocationCalculator.computeBusinessShareCop4(
            totalBillCop4: billCop4,
            businessShareBps: shareBps,
          )
        : null;

    return AlertDialog(
      title: Text(
        _isEditingAllocation
            ? 'Ajustar reparto del gasto'
            : 'Registrar gasto o recibo',
      ),
      content: SizedBox(
        width: 560,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (!_isEditingAllocation) ...[
                Row(
                  children: [
                    Expanded(
                      flex: 3,
                      child: DropdownButtonFormField<String>(
                        initialValue: _selectedCategoryId,
                        decoration: const InputDecoration(
                          labelText: 'Categoría *',
                          border: OutlineInputBorder(),
                        ),
                        items: [
                          for (final c in categories)
                            DropdownMenuItem(
                              value: c.id,
                              child: Text(c.name),
                            ),
                        ],
                        onChanged: (id) {
                          setState(() {
                            _selectedCategoryId = id;
                            final cat = categories
                                .where((c) => c.id == id)
                                .firstOrNull;
                            if (cat != null) {
                              if (cat.isSharedByDefault) {
                                if (cat.defaultBusinessShareBps == null) {
                                  _isPendingAllocation = true;
                                } else {
                                  _isPendingAllocation = false;
                                  _sharePctCtrl.text =
                                      (cat.defaultBusinessShareBps! / 100)
                                          .toStringAsFixed(0);
                                }
                              } else {
                                _isPendingAllocation = false;
                                _sharePctCtrl.text = '100';
                              }
                            }
                          });
                        },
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
                  ],
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _descCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Descripción *',
                    hintText: 'Ej. Recibo de luz noviembre / Cartuchos tinta',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _billCtrl,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'Valor total del recibo (COP) *',
                          border: OutlineInputBorder(),
                        ),
                        onChanged: (_) => setState(() {}),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: DropdownButtonFormField<ExpensePaymentSource>(
                        initialValue: _paidFrom,
                        decoration: const InputDecoration(
                          labelText: 'Pagado desde',
                          border: OutlineInputBorder(),
                        ),
                        items: const [
                          DropdownMenuItem(
                            value: ExpensePaymentSource.cashDrawer,
                            child: Text('Caja de efectivo'),
                          ),
                          DropdownMenuItem(
                            value: ExpensePaymentSource.nequiBusiness,
                            child: Text('Nequi'),
                          ),
                          DropdownMenuItem(
                            value: ExpensePaymentSource.personalHome,
                            child: Text('Fondo personal / hogar'),
                          ),
                        ],
                        onChanged: (v) {
                          if (v != null) setState(() => _paidFrom = v);
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
              ],
              CheckboxListTile(
                dense: true,
                contentPadding: EdgeInsets.zero,
                value: _absorbedInProductCost,
                title: const Text(
                  'Ya incluido en el costo de un producto o servicio (ej. tinta / flete)',
                ),
                subtitle: const Text(
                  'Evita contar dos veces el mismo costo en los resultados.',
                ),
                onChanged: (v) =>
                    setState(() => _absorbedInProductCost = v ?? false),
              ),
              if (!_absorbedInProductCost) ...[
                CheckboxListTile(
                  dense: true,
                  contentPadding: EdgeInsets.zero,
                  value: _isPendingAllocation,
                  title: const Text('Porcentaje comercial pendiente de acordar'),
                  onChanged: (v) =>
                      setState(() => _isPendingAllocation = v ?? false),
                ),
                if (!_isPendingAllocation) ...[
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      SizedBox(
                        width: 160,
                        child: TextField(
                          controller: _sharePctCtrl,
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          decoration: const InputDecoration(
                            labelText: '% para el negocio',
                            border: OutlineInputBorder(),
                          ),
                          onChanged: (_) => setState(() {}),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: TextField(
                          controller: _basisCtrl,
                          decoration: const InputDecoration(
                            labelText: 'Base del reparto (opcional)',
                            hintText: 'Ej. Acuerdo familiar 30% papelería',
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ],
              const SizedBox(height: 14),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: isDark ? AppColors.darkCanvas : AppColors.lightCanvas,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: theme.dividerColor),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Importe imputado al negocio:'),
                    Text(
                      _absorbedInProductCost
                          ? '\$ 0 (absorbido en costo)'
                          : (_isPendingAllocation
                                ? 'Pendiente de reparto'
                                : (imputedCop4 == null
                                      ? '—'
                                      : Money.fromCop4(imputedCop4)
                                            .formatCop())),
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
