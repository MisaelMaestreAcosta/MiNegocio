import 'package:intl/intl.dart';

/// Exact monetary value stored in ten-thousandths of COP (1 COP = 10,000 units).
///
/// Using scaled integers avoids binary floating-point rounding errors when
/// dividing bulk purchase presentations (e.g., boxes) into single units.
class Money implements Comparable<Money> {
  /// Number of sub-units per 1 COP.
  static const int scale = 10000;

  /// Zero monetary amount.
  static const Money zero = Money.fromCop4(0);

  /// Raw amount in ten-thousandths of COP.
  final int cop4;

  const Money.fromCop4(this.cop4);

  /// Creates a [Money] value from whole Colombian pesos.
  const Money.fromPesos(int pesos) : cop4 = pesos * scale;

  bool get isZero => cop4 == 0;
  bool get isNegative => cop4 < 0;
  bool get isPositive => cop4 > 0;

  /// Whole pesos rounded half-up to the nearest peso.
  int toRoundedPesos() {
    if (cop4 >= 0) {
      return (cop4 + (scale ~/ 2)) ~/ scale;
    }
    return -((-cop4 + (scale ~/ 2)) ~/ scale);
  }

  Money operator +(Money other) => Money.fromCop4(cop4 + other.cop4);
  Money operator -(Money other) => Money.fromCop4(cop4 - other.cop4);
  Money operator -() => Money.fromCop4(-cop4);

  Money abs() => Money.fromCop4(cop4.abs());

  /// Formats the amount in Colombian pesos using dot thousands separators
  /// (e.g. "$ 4.850.000" or "- $ 200").
  String formatCop() {
    final formatter = NumberFormat('#,##0', 'es_CO');
    final rounded = toRoundedPesos();
    final formattedAbs = formatter.format(rounded.abs());
    return rounded < 0 ? '- \$ $formattedAbs' : '\$ $formattedAbs';
  }

  @override
  int compareTo(Money other) => cop4.compareTo(other.cop4);

  @override
  bool operator ==(Object other) => other is Money && other.cop4 == cop4;

  @override
  int get hashCode => cop4.hashCode;

  @override
  String toString() => formatCop();
}

/// Result of evaluating a product's projected unit profitability (RN01 / CA01).
class UnitProfitability {
  final Money salePrice;
  final Money? unitCost;
  final Money? unitProfit;

  /// Gross margin in basis points (100 bps = 1.00%, -2000 bps = -20.00%).
  /// Null when cost is pending or sale price is zero.
  final int? grossMarginBps;

  const UnitProfitability({
    required this.salePrice,
    required this.unitCost,
    required this.unitProfit,
    required this.grossMarginBps,
  });

  bool get isCostPending => unitCost == null;
  bool get isLoss => unitProfit != null && unitProfit!.isNegative;

  /// Margin percentage as a decimal value for display (e.g. -20.0 for -20%).
  double? get grossMarginPercent =>
      grossMarginBps == null ? null : grossMarginBps! / 100.0;
}

/// Pure domain calculations for product profitability and target pricing.
class ProfitabilityCalculator {
  const ProfitabilityCalculator._();

  /// Computes unit profit and gross margin from [salePrice] and optional [unitCost].
  static UnitProfitability evaluate({
    required Money salePrice,
    Money? unitCost,
  }) {
    if (unitCost == null) {
      return UnitProfitability(
        salePrice: salePrice,
        unitCost: null,
        unitProfit: null,
        grossMarginBps: null,
      );
    }

    final profit = salePrice - unitCost;
    int? marginBps;
    if (salePrice.cop4 > 0) {
      // Scale profit by 10,000 bps before integer division for exact rounding.
      final numerator = BigInt.from(profit.cop4) * BigInt.from(10000);
      final denominator = BigInt.from(salePrice.cop4);
      final half = denominator ~/ BigInt.two;
      final rounded = numerator >= BigInt.zero
          ? (numerator + half) ~/ denominator
          : -((-numerator + half) ~/ denominator);
      marginBps = rounded.toInt();
    }

    return UnitProfitability(
      salePrice: salePrice,
      unitCost: unitCost,
      unitProfit: profit,
      grossMarginBps: marginBps,
    );
  }

  /// Suggests a unit sale price for a target gross margin in basis points
  /// where 0 <= [targetMarginBps] < 10000 (0% to <100%).
  static Money suggestSalePrice({
    required Money unitCost,
    required int targetMarginBps,
  }) {
    if (targetMarginBps < 0 || targetMarginBps >= 10000) {
      throw RangeError.range(
        targetMarginBps,
        0,
        9999,
        'targetMarginBps',
        'Target margin must be between 0% and less than 100%.',
      );
    }

    final denominator = BigInt.from(10000 - targetMarginBps);
    final numerator = BigInt.from(unitCost.cop4) * BigInt.from(10000);
    final half = denominator ~/ BigInt.two;
    final suggestedCop4 = ((numerator + half) ~/ denominator).toInt();
    return Money.fromCop4(suggestedCop4);
  }
}
