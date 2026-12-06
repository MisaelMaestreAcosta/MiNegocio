import 'package:material_ui/material_ui.dart';
import 'package:mi_negocio/core/money/money.dart';
import 'package:mi_negocio/core/theme/app_theme.dart';

/// Quick calculator dialog to simulate unit profitability and suggested prices (CA01).
class PriceSimulatorDialog extends StatefulWidget {
  final Money? initialCost;
  final Money? initialPrice;

  const PriceSimulatorDialog({
    super.key,
    this.initialCost,
    this.initialPrice,
  });

  @override
  State<PriceSimulatorDialog> createState() => _PriceSimulatorDialogState();
}

class _PriceSimulatorDialogState extends State<PriceSimulatorDialog> {
  late final TextEditingController _costCtrl;
  late final TextEditingController _priceCtrl;
  late final TextEditingController _marginCtrl;

  @override
  void initState() {
    super.initState();
    _costCtrl = TextEditingController(
      text: widget.initialCost == null
          ? '1200'
          : widget.initialCost!.toRoundedPesos().toString(),
    );
    _priceCtrl = TextEditingController(
      text: widget.initialPrice == null
          ? '1500'
          : widget.initialPrice!.toRoundedPesos().toString(),
    );
    _marginCtrl = TextEditingController(text: '30');
  }

  @override
  void dispose() {
    _costCtrl.dispose();
    _priceCtrl.dispose();
    _marginCtrl.dispose();
    super.dispose();
  }

  Money? _parsePesos(String raw) {
    final clean = raw.trim().replaceAll('.', '').replaceAll(',', '');
    if (clean.isEmpty) return null;
    final parsed = int.tryParse(clean);
    if (parsed == null || parsed < 0) return null;
    return Money.fromPesos(parsed);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cost = _parsePesos(_costCtrl.text);
    final price = _parsePesos(_priceCtrl.text);
    final targetMargin = double.tryParse(_marginCtrl.text.replaceAll(',', '.'));

    final eval = price == null
        ? null
        : ProfitabilityCalculator.evaluate(salePrice: price, unitCost: cost);

    Money? suggestedPrice;
    if (cost != null &&
        targetMargin != null &&
        targetMargin >= 0 &&
        targetMargin < 100) {
      suggestedPrice = ProfitabilityCalculator.suggestSalePrice(
        unitCost: cost,
        targetMarginBps: (targetMargin * 100).round(),
      );
    }

    return AlertDialog(
      title: const Text('Simulador de precio y margen'),
      content: SizedBox(
        width: 440,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Calcula si un producto deja ganancia o pérdida y estima un precio orientativo según el margen deseado.',
              style: theme.textTheme.bodySmall,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _costCtrl,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Costo unitario (COP)',
                      border: OutlineInputBorder(),
                    ),
                    onChanged: (_) => setState(() {}),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextField(
                    controller: _priceCtrl,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Precio de venta (COP)',
                      border: OutlineInputBorder(),
                    ),
                    onChanged: (_) => setState(() {}),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _marginCtrl,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'Margen deseado (%) — menor a 100%',
                border: OutlineInputBorder(),
              ),
              onChanged: (_) => setState(() {}),
            ),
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
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _ResultRow(
                    label: 'Ganancia / pérdida por unidad',
                    value: eval == null || eval.isCostPending
                        ? 'Costo pendiente'
                        : eval.unitProfit!.formatCop(),
                    valueColor: eval != null && eval.isLoss
                        ? theme.colorScheme.error
                        : null,
                  ),
                  const SizedBox(height: 6),
                  _ResultRow(
                    label: 'Margen bruto real',
                    value: eval == null || eval.grossMarginPercent == null
                        ? 'Pendiente'
                        : '${eval.grossMarginPercent!.toStringAsFixed(1)} %',
                    valueColor: eval != null && eval.isLoss
                        ? theme.colorScheme.error
                        : null,
                  ),
                  const Divider(height: 18),
                  _ResultRow(
                    label: 'Precio orientativo sugerido',
                    value: suggestedPrice?.formatCop() ?? 'Ingresa costo y % válido',
                    valueColor: AppColors.primary,
                    bold: true,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      actions: [
        if (suggestedPrice != null)
          TextButton(
            onPressed: () {
              _priceCtrl.text = suggestedPrice!.toRoundedPesos().toString();
              setState(() {});
            },
            child: const Text('Probar precio sugerido'),
          ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cerrar'),
        ),
      ],
    );
  }
}

class _ResultRow extends StatelessWidget {
  final String label;
  final String value;
  final Color? valueColor;
  final bool bold;

  const _ResultRow({
    required this.label,
    required this.value,
    this.valueColor,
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
            fontWeight: bold ? FontWeight.w700 : FontWeight.w600,
            color: valueColor,
          ),
        ),
      ],
    );
  }
}
