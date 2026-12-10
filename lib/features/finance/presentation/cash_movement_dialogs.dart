import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mi_negocio/core/money/money.dart';
import 'package:mi_negocio/features/finance/application/finance_providers.dart';
import 'package:mi_negocio/features/finance/domain/finance_models.dart';
import 'package:uuid/uuid.dart';

/// Modal dialog for recording opening float, owner contribution, withdrawal, or Nequi movement.
class ManualMoneyMovementDialog extends ConsumerStatefulWidget {
  final String movementDate;
  final MoneyAccount initialAccount;
  final MoneyDirection initialDirection;
  final MoneyMovementCategory initialCategory;
  final String title;

  const ManualMoneyMovementDialog({
    super.key,
    required this.movementDate,
    required this.initialAccount,
    required this.initialDirection,
    required this.initialCategory,
    required this.title,
  });

  @override
  ConsumerState<ManualMoneyMovementDialog> createState() =>
      _ManualMoneyMovementDialogState();
}

class _ManualMoneyMovementDialogState
    extends ConsumerState<ManualMoneyMovementDialog> {
  final String _operationKey = 'money-${const Uuid().v7()}';
  final _amountCtrl = TextEditingController();
  final _notesCtrl = TextEditingController();

  late MoneyAccount _account;
  late MoneyDirection _direction;
  late MoneyMovementCategory _category;
  bool _isSaving = false;
  String? _errorText;

  @override
  void initState() {
    super.initState();
    _account = widget.initialAccount;
    _direction = widget.initialDirection;
    _category = widget.initialCategory;
  }

  @override
  void dispose() {
    _amountCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final clean = _amountCtrl.text.trim().replaceAll('.', '').replaceAll(',', '');
    final pesos = int.tryParse(clean);
    if (pesos == null || pesos <= 0) {
      setState(() => _errorText = 'Ingresa un importe mayor a 0.');
      return;
    }

    setState(() {
      _isSaving = true;
      _errorText = null;
    });

    try {
      await ref
          .read(cashRepositoryProvider)
          .recordMoneyMovement(
            operationKey: _operationKey,
            movementDate: widget.movementDate,
            account: _account,
            direction: _direction,
            category: _category,
            amountCop4: Money.fromPesos(pesos).cop4,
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

    return AlertDialog(
      title: Text(widget.title),
      content: SizedBox(
        width: 440,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            DropdownButtonFormField<MoneyAccount>(
              initialValue: _account,
              decoration: const InputDecoration(
                labelText: 'Cuenta',
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(
                  value: MoneyAccount.cashDrawer,
                  child: Text('Caja de efectivo'),
                ),
                DropdownMenuItem(
                  value: MoneyAccount.nequiPersonal,
                  child: Text('Nequi'),
                ),
              ],
              onChanged: (v) {
                if (v != null) setState(() => _account = v);
              },
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<MoneyMovementCategory>(
              initialValue: _category,
              decoration: const InputDecoration(
                labelText: 'Tipo de movimiento',
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(
                  value: MoneyMovementCategory.openingFloat,
                  child: Text('Base inicial de caja (entrada)'),
                ),
                DropdownMenuItem(
                  value: MoneyMovementCategory.ownerContribution,
                  child: Text('Aporte personal al negocio (entrada)'),
                ),
                DropdownMenuItem(
                  value: MoneyMovementCategory.ownerWithdrawal,
                  child: Text('Retiro personal (salida)'),
                ),
                DropdownMenuItem(
                  value: MoneyMovementCategory.personalNonBusiness,
                  child: Text('Movimiento personal Nequi (no es del negocio)'),
                ),
                DropdownMenuItem(
                  value: MoneyMovementCategory.pendingClassification,
                  child: Text('Movimiento dudoso (pendiente por revisar)'),
                ),
              ],
              onChanged: (v) {
                if (v == null) return;
                setState(() {
                  _category = v;
                  _direction = v == MoneyMovementCategory.ownerWithdrawal
                      ? MoneyDirection.outflow
                      : MoneyDirection.inflow;
                });
              },
            ),
            if (_category == MoneyMovementCategory.personalNonBusiness ||
                _category == MoneyMovementCategory.pendingClassification) ...[
              const SizedBox(height: 10),
              SegmentedButton<MoneyDirection>(
                segments: const [
                  ButtonSegment(
                    value: MoneyDirection.inflow,
                    label: Text('Entrada (+)'),
                  ),
                  ButtonSegment(
                    value: MoneyDirection.outflow,
                    label: Text('Salida (-)'),
                  ),
                ],
                selected: {_direction},
                onSelectionChanged: (v) => setState(() => _direction = v.first),
              ),
            ],
            const SizedBox(height: 12),
            TextField(
              controller: _amountCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Importe (COP) *',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _notesCtrl,
              decoration: const InputDecoration(
                labelText: 'Descripción / Nota',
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
          child: Text(_isSaving ? 'Guardando...' : 'Guardar'),
        ),
      ],
    );
  }
}

/// Modal dialog to transfer funds atomically between Cash Drawer and Nequi (RN06).
class AccountTransferDialog extends ConsumerStatefulWidget {
  final String movementDate;

  const AccountTransferDialog({super.key, required this.movementDate});

  @override
  ConsumerState<AccountTransferDialog> createState() =>
      _AccountTransferDialogState();
}

class _AccountTransferDialogState extends ConsumerState<AccountTransferDialog> {
  final String _operationKey = 'transfer-${const Uuid().v7()}';
  final _amountCtrl = TextEditingController();
  final _notesCtrl = TextEditingController();

  bool _cashToNequi = true;
  bool _isSaving = false;
  String? _errorText;

  @override
  void dispose() {
    _amountCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final clean = _amountCtrl.text.trim().replaceAll('.', '').replaceAll(',', '');
    final pesos = int.tryParse(clean);
    if (pesos == null || pesos <= 0) {
      setState(() => _errorText = 'Ingresa un importe mayor a 0.');
      return;
    }

    setState(() {
      _isSaving = true;
      _errorText = null;
    });

    try {
      await ref
          .read(cashRepositoryProvider)
          .recordTransfer(
            operationKey: _operationKey,
            movementDate: widget.movementDate,
            fromAccount: _cashToNequi
                ? MoneyAccount.cashDrawer
                : MoneyAccount.nequiPersonal,
            toAccount: _cashToNequi
                ? MoneyAccount.nequiPersonal
                : MoneyAccount.cashDrawer,
            amountCop4: Money.fromPesos(pesos).cop4,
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
    return AlertDialog(
      title: const Text('Traslado entre Caja y Nequi'),
      content: SizedBox(
        width: 440,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SegmentedButton<bool>(
              segments: const [
                ButtonSegment(value: true, label: Text('Caja → Nequi')),
                ButtonSegment(value: false, label: Text('Nequi → Caja')),
              ],
              selected: {_cashToNequi},
              onSelectionChanged: (v) => setState(() => _cashToNequi = v.first),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: _amountCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Monto a trasladar (COP) *',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _notesCtrl,
              decoration: const InputDecoration(
                labelText: 'Nota (opcional)',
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
          child: Text(_isSaving ? 'Guardando...' : 'Confirmar traslado'),
        ),
      ],
    );
  }
}
