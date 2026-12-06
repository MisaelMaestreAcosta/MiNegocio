import 'package:flutter_test/flutter_test.dart';
import 'package:mi_negocio/core/money/money.dart';

void main() {
  group('Money', () {
    test('formats Colombian pesos cleanly', () {
      expect(const Money.fromPesos(4850000).formatCop(), '\$ 4.850.000');
      expect(const Money.fromPesos(-200).formatCop(), '- \$ 200');
      expect(Money.zero.formatCop(), '\$ 0');
    });

    test('preserves exact sub-peso precision for box-to-unit division', () {
      // 14,500 COP / 12 units = 1,208.3333 COP (12083333 cop4)
      const unitCost = Money.fromCop4(12083333);
      expect(unitCost.toRoundedPesos(), 1208);
    });
  });

  group('ProfitabilityCalculator (CA01)', () {
    test('reports unit loss and -20% margin when cost exceeds sale price', () {
      final result = ProfitabilityCalculator.evaluate(
        salePrice: const Money.fromPesos(1000),
        unitCost: const Money.fromPesos(1200),
      );

      expect(result.isCostPending, isFalse);
      expect(result.isLoss, isTrue);
      expect(result.unitProfit, const Money.fromPesos(-200));
      expect(result.grossMarginBps, -2000);
      expect(result.grossMarginPercent, -20.0);
    });

    test('marks margin as pending when unit cost is missing', () {
      final result = ProfitabilityCalculator.evaluate(
        salePrice: const Money.fromPesos(1000),
        unitCost: null,
      );

      expect(result.isCostPending, isTrue);
      expect(result.unitProfit, isNull);
      expect(result.grossMarginBps, isNull);
    });

    test('suggests sale price for target margin', () {
      // Cost 1,000 COP with 20% target margin -> 1,000 / 0.80 = 1,250 COP
      final suggested = ProfitabilityCalculator.suggestSalePrice(
        unitCost: const Money.fromPesos(1000),
        targetMarginBps: 2000,
      );

      expect(suggested, const Money.fromPesos(1250));
    });
  });
}
