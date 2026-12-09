import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mi_negocio/core/database/app_database.dart';
import 'package:mi_negocio/core/money/money.dart';
import 'package:mi_negocio/features/orders/application/orders_providers.dart';
import 'package:mi_negocio/features/orders/domain/order_models.dart';

/// Dialog for creating or editing an offline WhatsApp custom job or customer product request.
class OrderFormDialog extends ConsumerStatefulWidget {
  const OrderFormDialog({
    super.key,
    required this.initialKind,
    this.existingOrder,
  });

  final OrderKind initialKind;
  final OrderSummary? existingOrder;

  @override
  ConsumerState<OrderFormDialog> createState() => _OrderFormDialogState();
}

class _OrderFormDialogState extends ConsumerState<OrderFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late OrderKind _orderKind;
  late final TextEditingController _descriptionCtrl;
  late final TextEditingController _customerCtrl;
  late final TextEditingController _contactCtrl;
  late final TextEditingController _priceCtrl;
  late final TextEditingController _notesCtrl;
  String? _dueDate;
  bool _saving = false;
  String? _errorText;

  bool get _isEditing => widget.existingOrder != null;

  @override
  void initState() {
    super.initState();
    final existing = widget.existingOrder;
    _orderKind = existing?.orderKind ?? widget.initialKind;
    _descriptionCtrl = TextEditingController(
      text: existing?.description ?? '',
    );
    _customerCtrl = TextEditingController(text: existing?.customerName ?? '');
    _contactCtrl = TextEditingController(text: existing?.contactRef ?? '');
    _priceCtrl = TextEditingController(
      text: existing?.agreedPriceCop4 != null
          ? Money.fromCop4(existing!.agreedPriceCop4!).toRoundedPesos().toString()
          : '',
    );
    _notesCtrl = TextEditingController(text: existing?.notes ?? '');
    _dueDate = existing?.dueDate;
  }

  @override
  void dispose() {
    _descriptionCtrl.dispose();
    _customerCtrl.dispose();
    _contactCtrl.dispose();
    _priceCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickDueDate() async {
    final now = DateTime.now();
    final initial = _dueDate != null ? DateTime.tryParse(_dueDate!) ?? now : now;
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(2024),
      lastDate: DateTime(2035),
    );
    if (picked != null && mounted) {
      setState(() => _dueDate = formatIsoDate(picked));
    }
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _saving = true;
      _errorText = null;
    });

    try {
      final rawPrice = _priceCtrl.text.trim();
      final agreedPriceCop4 = rawPrice.isEmpty
          ? null
          : Money.fromPesos(int.parse(rawPrice)).cop4;

      await ref
          .read(ordersRepositoryProvider)
          .saveOrder(
            existingId: widget.existingOrder?.id,
            orderKind: _orderKind,
            customerName: _customerCtrl.text,
            contactRef: _contactCtrl.text,
            description: _descriptionCtrl.text,
            dueDate: _dueDate,
            agreedPriceCop4: agreedPriceCop4,
            notes: _notesCtrl.text,
          );

      if (mounted) {
        Navigator.of(context).pop(true);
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
    final title = _isEditing
        ? 'Editar ${_orderKind.labelEs.toLowerCase()}'
        : (_orderKind == OrderKind.customJob
              ? 'Nuevo encargo de WhatsApp'
              : 'Nueva solicitud de surtido');

    return AlertDialog(
      title: Text(title),
      content: SizedBox(
        width: 520,
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (!_isEditing) ...[
                  SegmentedButton<OrderKind>(
                    segments: const [
                      ButtonSegment<OrderKind>(
                        value: OrderKind.customJob,
                        label: Text('Encargo WhatsApp'),
                        icon: Icon(Icons.print_outlined, size: 18),
                      ),
                      ButtonSegment<OrderKind>(
                        value: OrderKind.productRequest,
                        label: Text('Solicitud de surtido'),
                        icon: Icon(Icons.playlist_add_outlined, size: 18),
                      ),
                    ],
                    selected: {_orderKind},
                    onSelectionChanged: (selection) {
                      setState(() => _orderKind = selection.first);
                    },
                  ),
                  const SizedBox(height: 16),
                ],
                TextFormField(
                  controller: _descriptionCtrl,
                  maxLines: 2,
                  decoration: InputDecoration(
                    labelText: _orderKind == OrderKind.customJob
                        ? 'Descripción del trabajo o encargo *'
                        : 'Producto solicitado por el cliente *',
                    hintText: _orderKind == OrderKind.customJob
                        ? 'Ej. Anillado + 40 impresiones a color de trabajo escolar'
                        : 'Ej. Marcadores acrílicos punta fina x12',
                    border: const OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Ingresa una descripción clara.';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _customerCtrl,
                        decoration: const InputDecoration(
                          labelText: 'Cliente',
                          hintText: 'Nombre o referencia',
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextFormField(
                        controller: _contactCtrl,
                        decoration: const InputDecoration(
                          labelText: 'WhatsApp / teléfono',
                          hintText: 'Ej. 3001234567',
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _priceCtrl,
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        decoration: InputDecoration(
                          labelText: _orderKind == OrderKind.customJob
                              ? 'Valor pactado (COP)'
                              : 'Precio estimado (COP)',
                          hintText: 'Opcional si aún está por definir',
                          prefixText: r'$ ',
                          border: const OutlineInputBorder(),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: InputDecorator(
                        decoration: const InputDecoration(
                          labelText: 'Fecha esperada',
                          border: OutlineInputBorder(),
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                _dueDate ?? 'Sin fecha',
                                style: Theme.of(context).textTheme.bodyMedium,
                              ),
                            ),
                            IconButton(
                              tooltip: 'Elegir fecha',
                              onPressed: _pickDueDate,
                              icon: const Icon(
                                Icons.calendar_today_outlined,
                                size: 18,
                              ),
                            ),
                            if (_dueDate != null)
                              IconButton(
                                tooltip: 'Quitar fecha',
                                onPressed: () =>
                                    setState(() => _dueDate = null),
                                icon: const Icon(Icons.close, size: 18),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _notesCtrl,
                  maxLines: 2,
                  decoration: const InputDecoration(
                    labelText: 'Notas adicionales',
                    hintText: 'Especificaciones de papel, color, abono previo, etc.',
                    border: OutlineInputBorder(),
                  ),
                ),
                if (_errorText != null) ...[
                  const SizedBox(height: 12),
                  Text(
                    _errorText!,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.error,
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
          onPressed: _saving ? null : () => Navigator.of(context).pop(false),
          child: const Text('Cancelar'),
        ),
        FilledButton(
          onPressed: _saving ? null : _submit,
          child: Text(_isEditing ? 'Guardar cambios' : 'Registrar'),
        ),
      ],
    );
  }
}
