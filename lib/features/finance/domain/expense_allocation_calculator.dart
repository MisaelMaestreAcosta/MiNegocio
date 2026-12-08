import 'package:mi_negocio/features/finance/domain/finance_models.dart';

/// Pure integer arithmetic for shared household/store expense allocation (RN05 / CA07).
class ExpenseAllocationCalculator {
  const ExpenseAllocationCalculator._();

  /// Computes the business portion in COP4 from [totalBillCop4] and [businessShareBps] (0..10000).
  /// Returns `null` when [businessShareBps] is unknown (`PENDING_ALLOCATION`).
  static int? computeBusinessShareCop4({
    required int totalBillCop4,
    required int? businessShareBps,
  }) {
    if (totalBillCop4 <= 0) {
      throw ArgumentError.value(
        totalBillCop4,
        'totalBillCop4',
        'Total bill amount must be greater than zero.',
      );
    }
    if (businessShareBps == null) {
      return null;
    }
    if (businessShareBps < 0 || businessShareBps > 10000) {
      throw RangeError.range(
        businessShareBps,
        0,
        10000,
        'businessShareBps',
        'Business share must be between 0% and 100%.',
      );
    }

    final numerator =
        BigInt.from(totalBillCop4) * BigInt.from(businessShareBps);
    final denominator = BigInt.from(10000);
    final half = denominator ~/ BigInt.two;
    return ((numerator + half) ~/ denominator).toInt();
  }

  /// Resolves allocation status avoiding double counting when cost is already absorbed (RN05).
  static ExpenseAllocationStatus resolveAllocationStatus({
    required int? businessShareBps,
    required bool absorbedInProductCost,
  }) {
    if (absorbedInProductCost) {
      return ExpenseAllocationStatus.absorbedInProductCost;
    }
    if (businessShareBps == null) {
      return ExpenseAllocationStatus.pendingAllocation;
    }
    return ExpenseAllocationStatus.allocated;
  }
}
