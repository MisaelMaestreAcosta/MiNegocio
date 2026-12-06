import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mi_negocio/core/money/money.dart';
import 'package:mi_negocio/core/theme/app_theme.dart';
import 'package:mi_negocio/features/daily_closure/application/daily_closure_providers.dart';
import 'package:mi_negocio/features/daily_closure/domain/daily_closure_calculator.dart';
import 'package:mi_negocio/features/daily_closure/domain/daily_closure_models.dart';

/// Modal dialog to close or correct a business day with live reconciliation preview (RN02 / CA02).
class DailyClosureDialog extends ConsumerStatefulWidget {
  final String businessDate;
  final DailyClosureReconciliation initialReconciliation;

  const DailyClosureDialog({
    super.key,
    required this.businessDate,
    required this.initialReconciliation,
  });

  @override
  ConsumerState<DailyClosureDialog> createState() => _DailyClosureDialogState();
}

class _DailyClosureDialogState extends ConsumerState<DailyClosureDialog> {
  late final TextEditingController _declaredCtrl;
  late final TextEditingController _countedCashCtrl;
  late final TextEditingController _nequiCtrl;
  final _reopenReasonCtrl = TextEditingController();
  late final TextEditingController _notesCtrl;

  late DeclarationScope _scope;
  bool _isSaving = false;
  String? _errorText;

  bool get _hasExistingClosure =>
      widget.initialReconciliation.currentClosure != null;

  @override
  void initState() {
    super.initState();
    final init = widget.initialReconciliation;
    _scope = init.declarationScope ?? DeclarationScope.totalDaySales;
    _declaredCtrl = TextEditingController(
      text: init.currentClosure == null
          ? (init.totalItemizedSalesCop4 > 0
                ? init.totalItemizedSales.toRoundedPesos().toString()
                : '')
          : init.declaredSales.toRoundedPesos().toString(),
    );
    _countedCashCtrl = TextEditingController(
      text: init.countedCash == null
          ? ''
          : init.countedCash!.toRoundedPesos().toString(),
    );
    _nequiCtrl = TextEditingController(
      text: init.confirmedNequiSales == null
          ? ''
          : init.confirmedNequiSales!.toRoundedPesos().toString(),
    );
    _notesCtrl = TextEditingController(
      text: init.currentClosure?.notes ?? '',
    );
  }

  @override
  void dispose() {
    _declaredCtrl.dispose();
    _countedCashCtrl.dispose();
    _nequiCtrl.dispose();
    _reopenReasonCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  int? _parseOptionalPesosCop4(String raw) {
    final clean = raw.trim().replaceAll('.', '').replaceAll(',', '');
    if (clean.isEmpty) return null;
    final parsed = int.tryParse(clean);
    if (parsed == null || parsed < 0) return -1;
    return Money.fromPesos(parsed).cop4;
  }

  Future<void> _submit() async {
    final declaredCop4 = switch (_scope) {
      DeclarationScope.detailedOnly || DeclarationScope.zeroConfirmed => 0,
      _ => _parseOptionalPesosCop4(_declaredCtrl.text),
    };
    if (declaredCop4 == null || declaredCop4 < 0) {
      setState(() => _errorText = 'Ingresa un total declarado válido en COP.');
      return;
    }

    final countedCashCop4 = _parseOptionalPesosCop4(_countedCashCtrl.text);
    if (countedCashCop4 == -1) {
      setState(() => _errorText = 'Efectivo contado inválido.');
      return;
    }

    final nequiCop4 = _parseOptionalPesosCop4(_nequiCtrl.text);
    if (nequiCop4 == -1) {
      setState(() => _errorText = 'Total Nequi reconocido inválido.');
      return;
    }

    if (_hasExistingClosure && _reopenReasonCtrl.text.trim().isEmpty) {
      setState(
        () => _errorText = 'Escribe el motivo para corregir o reabrir el cierre.',
      );
      return;
    }

    setState(() {
      _isSaving = true;
      _errorText = null;
    });

    try {
      await ref
          .read(dailyClosureRepositoryProvider)
          .saveDailyClosure(
            businessDate: widget.businessDate,
            scope: _scope,
            declaredSalesCop4: declaredCop4,
            countedCashCop4: countedCashCop4,
            confirmedNequiSalesCop4: nequiCop4,
            reopenReason: _hasExistingClosure ? _reopenReasonCtrl.text : null,
            notes: _notesCtrl.text,
          );
      if (mounted) Navigator.of(context).pop(true);
    } catch (e) {
      setState(() {
        _isSaving = false;
        _errorText = e
            .toString()
            .replaceFirst('Bad state: ', '')
            .replaceFirst('Invalid argument(s): ', '');
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final live =
        ref.watch(dailyReconciliationProvider(widget.businessDate)).valueOrNull ??
        widget.initialReconciliation;

    final rawDeclared = _parseOptionalPesosCop4(_declaredCtrl.text);
    final previewDeclared = switch (_scope) {
      DeclarationScope.detailedOnly || DeclarationScope.zeroConfirmed => 0,
      _ => (rawDeclared == null || rawDeclared < 0) ? 0 : rawDeclared,
    };
    final rawCash = _parseOptionalPesosCop4(_countedCashCtrl.text);
    final previewCash = (rawCash != null && rawCash >= 0) ? rawCash : null;

    final preview = DailyClosureCalculator.reconcile(
      businessDate: widget.businessDate,
      declarationScope: _scope,
      declaredSalesCop4: previewDeclared,
      includedItemizedSalesCop4: live.includedItemizedSalesCop4,
      additionalItemizedSalesCop4: live.additionalItemizedSalesCop4,
      knownCostRevenueCop4: live.knownCostRevenueCop4,
      knownCostOfSalesCop4: live.knownCostOfSalesCop4,
      hasMissingItemCosts: live.hasMissingItemCosts,
      expectedCashCop4: live.expectedCashCop4,
      countedCashCop4: previewCash,
    );

    final needsDeclaredAmount =
        _scope == DeclarationScope.totalDaySales ||
        _scope == DeclarationScope.additionalOnly;

    return AlertDialog(
      title: Text(
        _hasExistingClosure
            ? 'Corregir cierre · ${widget.businessDate}'
            : 'Cerrar el día · ${widget.businessDate}',
      ),
      content: SizedBox(
        width: 620,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              DropdownButtonFormField<DeclarationScope>(
                initialValue: _scope,
                decoration: const InputDecoration(
                  labelText: 'Alcance de lo que vas a registrar',
                  border: OutlineInputBorder(),
                ),
                items: const [
                  DropdownMenuItem(
                    value: DeclarationScope.totalDaySales,
                    child: Text('Total de ventas del día (incluye lo detallado)'),
                  ),
                  DropdownMenuItem(
                    value: DeclarationScope.additionalOnly,
                    child: Text('Solo ventas adicionales sin detallar'),
                  ),
                  DropdownMenuItem(
                    value: DeclarationScope.detailedOnly,
                    child: Text('Solo ventas ya detalladas (cierre completo)'),
                  ),
                  DropdownMenuItem(
                    value: DeclarationScope.zeroConfirmed,
                    child: Text('Confirmar día sin ventas (\$ 0)'),
                  ),
                ],
                onChanged: (v) {
                  if (v == null) return;
                  setState(() {
                    _scope = v;
                    _errorText = null;
                  });
                },
              ),
              if (needsDeclaredAmount) ...[
                const SizedBox(height: 12),
                TextField(
                  controller: _declaredCtrl,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: _scope == DeclarationScope.totalDaySales
                        ? 'Total de ventas del día (COP)'
                        : 'Ventas adicionales sin detalle (COP)',
                    border: const OutlineInputBorder(),
                  ),
                  onChanged: (_) => setState(() {}),
                ),
              ],
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _countedCashCtrl,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Efectivo contado en caja (opcional)',
                        border: OutlineInputBorder(),
                      ),
                      onChanged: (_) => setState(() {}),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextField(
                      controller: _nequiCtrl,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Nequi comercial reconocido (opcional)',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                ],
              ),
              if (_hasExistingClosure) ...[
                const SizedBox(height: 12),
                TextField(
                  controller: _reopenReasonCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Motivo de reapertura o corrección *',
                    hintText: 'Ej. Se ajustó total tras revisar cuaderno',
                    border: OutlineInputBorder(),
                  ),
                ),
              ],
              const SizedBox(height: 12),
              TextField(
                controller: _notesCtrl,
                decoration: const InputDecoration(
                  labelText: 'Notas del cierre (opcional)',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),

              // Live scope & reconciliation preview before saving (Section 05)
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: preview.status == DailyClosureStatus.discrepancyReview
                      ? theme.colorScheme.errorContainer
                      : (isDark ? AppColors.darkCanvas : AppColors.lightCanvas),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: theme.dividerColor),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Vista previa antes de guardar',
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 8),
                    _PreviewRow(
                      label: 'Ingreso total del día',
                      value: preview.effectiveTotalSales.formatCop(),
                      bold: true,
                    ),
                    const SizedBox(height: 4),
                    _PreviewRow(
                      label: 'Ventas detalladas',
                      value: preview.totalItemizedSales.formatCop(),
                    ),
                    const SizedBox(height: 4),
                    _PreviewRow(
                      label: 'Pendiente de desglose',
                      value: preview.unitemizedSales.formatCop(),
                    ),
                    const SizedBox(height: 4),
                    _PreviewRow(
                      label: 'Utilidad bruta comprobable',
                      value: preview.supportedGrossProfit.formatCop(),
                    ),
                    if (preview.cashDifference != null) ...[
                      const SizedBox(height: 4),
                      _PreviewRow(
                        label: 'Diferencia vs. efectivo esperado (${preview.expectedCash.formatCop()})',
                        value: preview.cashDifference!.formatCop(),
                      ),
                    ],
                    if (preview.status ==
                        DailyClosureStatus.discrepancyReview) ...[
                      const SizedBox(height: 8),
                      Text(
                        'Las ventas detalladas superan el total declarado por ${preview.discrepancy.formatCop()}. Revisa fecha, alcance o comprobantes.',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: theme.colorScheme.error,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              if (live.versionHistory.isNotEmpty) ...[
                const SizedBox(height: 12),
                Text(
                  'Historial de versiones (${live.versionHistory.length})',
                  style: theme.textTheme.labelMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                for (final v in live.versionHistory.take(3))
                  Text(
                    '• v${v.versionNumber} (${v.closureStatus}): ${Money.fromCop4(v.declaredSalesCop4).formatCop()}${v.reopenReason == null ? '' : ' — ${v.reopenReason}'}',
                    style: theme.textTheme.bodySmall,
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
          onPressed: _isSaving ? null : () => Navigator.of(context).pop(false),
          child: const Text('Cancelar'),
        ),
        FilledButton(
          onPressed: _isSaving ? null : _submit,
          child: Text(_isSaving ? 'Guardando...' : 'Confirmar cierre'),
        ),
      ],
    );
  }
}

class _PreviewRow extends StatelessWidget {
  final String label;
  final String value;
  final bool bold;

  const _PreviewRow({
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
        Text(label, style: theme.textTheme.bodySmall),
        Text(
          value,
          style: theme.textTheme.bodyMedium?.copyWith(
            fontWeight: bold ? FontWeight.w700 : FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
