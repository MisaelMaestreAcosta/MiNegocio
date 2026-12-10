import 'package:mi_negocio/core/quantity/quantity.dart';
import 'package:mi_negocio/features/purchases/domain/purchase_models.dart';

/// Pure integer arithmetic for bulk-to-unit conversions, extra-cost proration,
/// and product cost updates (RN04 / RN05 / CA04).
class PurchaseCostCalculator {
  const PurchaseCostCalculator._();

  /// Computes base units entered from [presentationQtyMilli] and [unitsPerPresentationMilli].
  static int computeTotalBaseUnitsMilli({
    required int presentationQtyMilli,
    required int unitsPerPresentationMilli,
  }) {
    if (presentationQtyMilli <= 0) {
      throw ArgumentError.value(
        presentationQtyMilli,
        'presentationQtyMilli',
        'Presentation quantity must be greater than zero.',
      );
    }
    if (unitsPerPresentationMilli <= 0) {
      throw ArgumentError.value(
        unitsPerPresentationMilli,
        'unitsPerPresentationMilli',
        'Units per presentation must be greater than zero.',
      );
    }

    final numerator =
        BigInt.from(presentationQtyMilli) *
        BigInt.from(unitsPerPresentationMilli);
    final total = (numerator ~/ BigInt.from(Quantity.scale)).toInt();
    if (total <= 0) {
      throw ArgumentError('Computed base units must be greater than zero.');
    }
    return total;
  }

  /// Allocates additional purchase costs (when prorated) and derives exact COP4 unit cost.
  static List<ComputedPurchaseLine> allocateAndComputeLines({
    required List<PurchaseLineDraft> lines,
    required int additionalCostsCop4,
    required AdditionalCostAllocation allocation,
  }) {
    if (lines.isEmpty) {
      throw ArgumentError('At least one purchase line is required.');
    }
    if (additionalCostsCop4 < 0) {
      throw ArgumentError.value(
        additionalCostsCop4,
        'additionalCostsCop4',
        'Additional costs cannot be negative.',
      );
    }

    final subtotalCop4 = lines.fold<int>(
      0,
      (sum, line) => sum + line.lineCostCop4,
    );

    final allocatedExtras = List<int>.filled(lines.length, 0);
    if (allocation == AdditionalCostAllocation.proratedToCost &&
        additionalCostsCop4 > 0) {
      var remainingExtra = additionalCostsCop4;
      for (var i = 0; i < lines.length; i++) {
        if (i == lines.length - 1) {
          // Assign integer remainder to the last line so sum matches exactly.
          allocatedExtras[i] = remainingExtra;
        } else {
          final numerator = subtotalCop4 > 0
              ? BigInt.from(additionalCostsCop4) *
                    BigInt.from(lines[i].lineCostCop4)
              : BigInt.from(additionalCostsCop4);
          final denominator = subtotalCop4 > 0
              ? BigInt.from(subtotalCop4)
              : BigInt.from(lines.length);
          final share = (numerator ~/ denominator).toInt();
          allocatedExtras[i] = share;
          remainingExtra -= share;
        }
      }
    }

    final computed = <ComputedPurchaseLine>[];
    for (var i = 0; i < lines.length; i++) {
      final line = lines[i];
      if (line.lineCostCop4 < 0) {
        throw ArgumentError.value(
          line.lineCostCop4,
          'lineCostCop4',
          'Line cost cannot be negative.',
        );
      }

      final baseUnitsMilli = computeTotalBaseUnitsMilli(
        presentationQtyMilli: line.presentationQtyMilli,
        unitsPerPresentationMilli: line.unitsPerPresentationMilli,
      );
      final effectiveCostCop4 = line.lineCostCop4 + allocatedExtras[i];
      final numerator =
          BigInt.from(effectiveCostCop4) * BigInt.from(Quantity.scale);
      final denominator = BigInt.from(baseUnitsMilli);
      final half = denominator ~/ BigInt.two;
      final unitCostCop4 = ((numerator + half) ~/ denominator).toInt();

      computed.add(
        ComputedPurchaseLine(
          draft: line,
          totalBaseUnitsMilli: baseUnitsMilli,
          allocatedExtraCostCop4: allocatedExtras[i],
          computedUnitCostCop4: unitCostCop4,
        ),
      );
    }

    return computed;
  }

  /// Computes the updated product unit cost in COP4 after receiving a purchase line.
  static int computeUpdatedProductCostCop4({
    required int currentStockMilli,
    required int? currentUnitCostCop4,
    required int addedUnitsMilli,
    required int incomingUnitCostCop4,
    required CostingMethod method,
  }) {
    if (addedUnitsMilli <= 0) {
      throw ArgumentError.value(
        addedUnitsMilli,
        'addedUnitsMilli',
        'Added units must be greater than zero.',
      );
    }

    if (method == CostingMethod.lastCost ||
        currentStockMilli <= 0 ||
        currentUnitCostCop4 == null) {
      return incomingUnitCostCop4;
    }

    final existingValue =
        BigInt.from(currentStockMilli) * BigInt.from(currentUnitCostCop4);
    final incomingValue =
        BigInt.from(addedUnitsMilli) * BigInt.from(incomingUnitCostCop4);
    final totalStock = BigInt.from(currentStockMilli + addedUnitsMilli);
    final half = totalStock ~/ BigInt.two;

    return ((existingValue + incomingValue + half) ~/ totalStock).toInt();
  }
}
