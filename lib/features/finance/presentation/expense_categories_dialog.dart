import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mi_negocio/features/finance/application/finance_providers.dart';

/// Modal catalog for configuring store expense categories and default shared percentages.
class ExpenseCategoriesDialog extends ConsumerStatefulWidget {
  const ExpenseCategoriesDialog({super.key});

  @override
  ConsumerState<ExpenseCategoriesDialog> createState() =>
      _ExpenseCategoriesDialogState();
}

class _ExpenseCategoriesDialogState
    extends ConsumerState<ExpenseCategoriesDialog> {
  final _nameCtrl = TextEditingController();
  final _shareCtrl = TextEditingController(text: '30');
  bool _isShared = false;
  String? _editingId;
  bool _isBusy = false;
  String? _errorText;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _shareCtrl.dispose();
    super.dispose();
  }

  void _clear() {
    setState(() {
      _editingId = null;
      _nameCtrl.clear();
      _shareCtrl.text = '30';
      _isShared = false;
      _errorText = null;
    });
  }

  Future<void> _save() async {
    final name = _nameCtrl.text.trim();
    if (name.isEmpty) {
      setState(() => _errorText = 'Escribe el nombre de la categoría.');
      return;
    }

    int? shareBps;
    if (_isShared) {
      final raw = _shareCtrl.text.trim().replaceAll(',', '.');
      if (raw.isNotEmpty) {
        final pct = double.tryParse(raw);
        if (pct == null || pct < 0 || pct > 100) {
          setState(
            () => _errorText = 'El porcentaje debe estar entre 0 y 100.',
          );
          return;
        }
        shareBps = (pct * 100).round();
      }
    }

    setState(() {
      _isBusy = true;
      _errorText = null;
    });

    try {
      await ref
          .read(expensesRepositoryProvider)
          .saveCategory(
            existingId: _editingId,
            name: name,
            isSharedByDefault: _isShared,
            defaultBusinessShareBps: shareBps,
          );
      _clear();
    } catch (e) {
      setState(() {
        _errorText = e.toString().replaceFirst('Bad state: ', '');
      });
    } finally {
      if (mounted) {
        setState(() => _isBusy = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final categoriesAsync = ref.watch(expenseCategoriesProvider);

    return AlertDialog(
      title: const Text('Categorías de gasto'),
      content: SizedBox(
        width: 540,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Define categorías como Luz, Internet, Tinta, Transporte o Arriendo, e indica si se comparten con la vivienda.',
              style: theme.textTheme.bodySmall,
            ),
            const SizedBox(height: 12),
            ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 210),
              child: categoriesAsync.when(
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (err, _) => Text('Error al cargar categorías: $err'),
                data: (rows) {
                  if (rows.isEmpty) {
                    return const Padding(
                      padding: EdgeInsets.symmetric(vertical: 14),
                      child: Text('Aún no hay categorías creadas.'),
                    );
                  }
                  return ListView.separated(
                    shrinkWrap: true,
                    itemCount: rows.length,
                    separatorBuilder: (_, _) => const Divider(height: 1),
                    itemBuilder: (_, idx) {
                      final cat = rows[idx];
                      final shareText = !cat.isSharedByDefault
                          ? 'Gasto 100 % del negocio'
                          : (cat.defaultBusinessShareBps == null
                                ? 'Compartido · % por definir'
                                : 'Compartido · ${(cat.defaultBusinessShareBps! / 100).toStringAsFixed(0)} % negocio');
                      return ListTile(
                        dense: true,
                        contentPadding: EdgeInsets.zero,
                        title: Text(
                          cat.name,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        subtitle: Text(shareText),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.edit_outlined, size: 18),
                              onPressed: _isBusy
                                  ? null
                                  : () {
                                      setState(() {
                                        _editingId = cat.id;
                                        _nameCtrl.text = cat.name;
                                        _isShared = cat.isSharedByDefault;
                                        _shareCtrl.text =
                                            cat.defaultBusinessShareBps == null
                                            ? ''
                                            : (cat.defaultBusinessShareBps! / 100)
                                                  .toStringAsFixed(0);
                                      });
                                    },
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete_outline, size: 18),
                              onPressed: _isBusy
                                  ? null
                                  : () => ref
                                        .read(expensesRepositoryProvider)
                                        .deactivateCategory(cat.id),
                            ),
                          ],
                        ),
                      );
                    },
                  );
                },
              ),
            ),
            const Divider(height: 22),
            TextField(
              controller: _nameCtrl,
              decoration: const InputDecoration(
                labelText: 'Nombre de categoría *',
                hintText: 'Ej. Energía eléctrica / Tinta / Transporte',
                isDense: true,
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: CheckboxListTile(
                    dense: true,
                    contentPadding: EdgeInsets.zero,
                    value: _isShared,
                    title: const Text('Compartido con vivienda'),
                    onChanged: (v) => setState(() => _isShared = v ?? false),
                  ),
                ),
                if (_isShared)
                  SizedBox(
                    width: 150,
                    child: TextField(
                      controller: _shareCtrl,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      decoration: const InputDecoration(
                        labelText: '% negocio',
                        isDense: true,
                        border: OutlineInputBorder(),
                      ),
                    ),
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
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                if (_editingId != null)
                  TextButton(
                    onPressed: _isBusy ? null : _clear,
                    child: const Text('Cancelar edición'),
                  ),
                const SizedBox(width: 8),
                FilledButton(
                  onPressed: _isBusy ? null : _save,
                  child: Text(_editingId == null ? 'Agregar' : 'Guardar'),
                ),
              ],
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cerrar'),
        ),
      ],
    );
  }
}
