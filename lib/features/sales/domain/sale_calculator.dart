import 'package:mi_negocio/core/quantity/quantity.dart';

/// Pure integer calculations for sale subtotals, returns and cash change (RN01).
class SaleCalculator {
  const SaleCalculator._();

  /// Computes exact COP4 line subtotal from [quantityMilli] and [unitPriceCop4].
  static int computeLineSubtotalCop4({
    required int quantityMilli,
    required int unitPriceCop4,
  }) {
    if (quantityMilli <= 0) {
      throw ArgumentError.value(
        quantityMilli,
        'quantityMilli',
        'Quantity must be greater than zero.',
      );
    }
    if (unitPriceCop4 < 0) {
      throw ArgumentError.value(
        unitPriceCop4,
        'unitPriceCop4',
        'Unit price cannot be negative.',
      );
    }

    final numerator =
        BigInt.from(quantityMilli) * BigInt.from(unitPriceCop4);
    final denominator = BigInt.from(Quantity.scale);
    final half = denominator ~/ BigInt.two;
    return ((numerator + half) ~/ denominator).toInt();
  }

  /// Computes exact change in COP4 for cash payments, enforcing sufficient cash.
  static int computeChangeCop4({
    required int cashDueCop4,
    required int cashReceivedCop4,
  }) {
    if (cashDueCop4 < 0) {
      throw ArgumentError.value(
        cashDueCop4,
        'cashDueCop4',
        'Cash due cannot be negative.',
      );
    }
    if (cashReceivedCop4 < cashDueCop4) {
      throw ArgumentError(
        'El efectivo recibido debe ser igual o mayor al valor a cobrar en efectivo.',
      );
    }
    return cashReceivedCop4 - cashDueCop4;
  }
}
