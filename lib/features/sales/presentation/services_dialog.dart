import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mi_negocio/core/money/money.dart';
import 'package:mi_negocio/features/sales/application/sales_providers.dart';

/// Modal catalog for store services (prints, copies, scans, custom work).
class ServicesDialog extends ConsumerStatefulWidget {
  const ServicesDialog({super.key});

  @override
  ConsumerState<ServicesDialog> createState() => _ServicesDialogState();
}

class _ServicesDialogState extends ConsumerState<ServicesDialog> {
  final _nameCtrl = TextEditingController();
  final _priceCtrl = TextEditingController();
  final _costCtrl = TextEditingController();
  String? _editingId;
  bool _isBusy = false;
  String? _errorText;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _priceCtrl.dispose();
    _costCtrl.dispose();
    super.dispose();
  }

  int? _parseOptionalCop4(String raw) {
    final clean = raw.trim().replaceAll('.', '').replaceAll(',', '');
    if (clean.isEmpty) return null;
    final val = int.tryParse(clean);
    if (val == null || val < 0) return -1;
    return Money.fromPesos(val).cop4;
  }

  void _clearForm() {
    setState(() {
      _editingId = null;
      _nameCtrl.clear();
      _priceCtrl.clear();
      _costCtrl.clear();
      _errorText = null;
    });
  }

  Future<void> _saveService() async {
    final name = _nameCtrl.text.trim();
    if (name.isEmpty) {
      setState(() => _errorText = 'Escribe el nombre del servicio.');
      return;
    }

    final priceCop4 = _parseOptionalCop4(_priceCtrl.text);
    if (priceCop4 == -1) {
      setState(() => _errorText = 'Precio sugerido inválido.');
      return;
    }

    final costCop4 = _parseOptionalCop4(_costCtrl.text);
    if (costCop4 == -1) {
      setState(() => _errorText = 'Costo estimado inválido.');
      return;
    }

    setState(() {
      _isBusy = true;
      _errorText = null;
    });

    try {
      await ref
          .read(salesRepositoryProvider)
          .saveService(
            existingId: _editingId,
            name: name,
            defaultPriceCop4: priceCop4,
            estimatedUnitCostCop4: costCop4,
          );
      _clearForm();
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
    final servicesAsync = ref.watch(activeServicesProvider);

    return AlertDialog(
      title: const Text('Servicios de la papelería'),
      content: SizedBox(
        width: 560,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Configura impresiones, fotocopias, escaneos o trabajos personalizados. Puedes dejar el precio vacío si la tarifa varía según el trabajo.',
              style: theme.textTheme.bodySmall,
            ),
            const SizedBox(height: 14),
            ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 220),
              child: servicesAsync.when(
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (err, _) => Text('Error al cargar servicios: $err'),
                data: (rows) {
                  if (rows.isEmpty) {
                    return const Padding(
                      padding: EdgeInsets.symmetric(vertical: 16),
                      child: Text('Aún no hay servicios registrados.'),
                    );
                  }
                  return ListView.separated(
                    shrinkWrap: true,
                    itemCount: rows.length,
                    separatorBuilder: (_, _) => const Divider(height: 1),
                    itemBuilder: (_, index) {
                      final s = rows[index];
                      final priceText = s.defaultPriceCop4 == null
                          ? 'Tarifa variable'
                          : Money.fromCop4(s.defaultPriceCop4!).formatCop();
                      final costText = s.estimatedUnitCostCop4 == null
                          ? 'Costo pendiente'
                          : 'Costo est.: ${Money.fromCop4(s.estimatedUnitCostCop4!).formatCop()}';

                      return ListTile(
                        dense: true,
                        contentPadding: EdgeInsets.zero,
                        title: Text(
                          s.name,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        subtitle: Text('$priceText · $costText'),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              tooltip: 'Editar servicio',
                              icon: const Icon(Icons.edit_outlined, size: 18),
                              onPressed: _isBusy
                                  ? null
                                  : () {
                                      setState(() {
                                        _editingId = s.id;
                                        _nameCtrl.text = s.name;
                                        _priceCtrl.text =
                                            s.defaultPriceCop4 == null
                                            ? ''
                                            : Money.fromCop4(
                                                s.defaultPriceCop4!,
                                              ).toRoundedPesos().toString();
                                        _costCtrl.text =
                                            s.estimatedUnitCostCop4 == null
                                            ? ''
                                            : Money.fromCop4(
                                                s.estimatedUnitCostCop4!,
                                              ).toRoundedPesos().toString();
                                      });
                                    },
                            ),
                            IconButton(
                              tooltip: 'Desactivar servicio',
                              icon: const Icon(Icons.delete_outline, size: 18),
                              onPressed: _isBusy
                                  ? null
                                  : () => ref
                                        .read(salesRepositoryProvider)
                                        .deactivateService(s.id),
                            ),
                          ],
                        ),
                      );
                    },
                  );
                },
              ),
            ),
            const Divider(height: 24),
            Text(
              _editingId == null ? 'Agregar servicio' : 'Editar servicio',
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  flex: 3,
                  child: TextField(
                    controller: _nameCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Nombre *',
                      hintText: 'Ej. Impresión a color',
                      isDense: true,
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  flex: 2,
                  child: TextField(
                    controller: _priceCtrl,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Precio (opc.)',
                      isDense: true,
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  flex: 2,
                  child: TextField(
                    controller: _costCtrl,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Costo est. (opc.)',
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
                    onPressed: _isBusy ? null : _clearForm,
                    child: const Text('Cancelar edición'),
                  ),
                const SizedBox(width: 8),
                FilledButton(
                  onPressed: _isBusy ? null : _saveService,
                  child: Text(_editingId == null ? 'Agregar' : 'Guardar cambios'),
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
