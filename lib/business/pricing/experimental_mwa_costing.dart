import '../../core/money/money.dart';

/// Experimental moving-weighted-average state for Q-05 evaluation only.
///
/// Q-05 is not owner-approved, so this class is intentionally not wired into
/// the application composition root or a posting command. It proves exact
/// arithmetic and the invariants that a future approved costing policy would
/// need. All persisted financial values remain integer minor units.
final class ExperimentalMwaState {
  const ExperimentalMwaState({
    required this.quantity,
    required this.inventoryValue,
  });

  static const ExperimentalMwaState empty = ExperimentalMwaState(
    quantity: Quantity.zero,
    inventoryValue: Money.zero,
  );

  final Quantity quantity;
  final Money inventoryValue;

  /// Adds received stock at its exact total landed value.
  ExperimentalMwaState receive({
    required Quantity quantity,
    required Money totalCost,
  }) {
    _requirePositive(quantity, 'received quantity');
    if (totalCost.isNegative) {
      throw ArgumentError.value(totalCost, 'totalCost', 'must not be negative');
    }
    return ExperimentalMwaState(
      quantity: this.quantity + quantity,
      inventoryValue: inventoryValue + totalCost,
    );
  }

  /// Issues stock using integer allocation against the current MWA pool.
  ///
  /// The allocation is `floor(pool value * issued quantity / pool quantity)`
  /// in minor units. This deterministic remainder policy is part of the
  /// experiment and must be explicitly approved before production use.
  ExperimentalMwaIssue issue(Quantity quantity) {
    _requirePositive(quantity, 'issued quantity');
    if (quantity.compareTo(this.quantity) > 0) {
      throw StateError('Cannot issue more stock than the current pool');
    }
    if (this.quantity.isZero) {
      throw StateError('Cannot issue from an empty pool');
    }

    final releasedCost = quantity == this.quantity
        ? inventoryValue
        : Money(
            _floorRatio(
              BigInt.from(inventoryValue.minorUnits) *
                  BigInt.from(quantity.milliUnits),
              BigInt.from(this.quantity.milliUnits),
            ),
          );
    return ExperimentalMwaIssue(
      releasedCost: releasedCost,
      remaining: ExperimentalMwaState(
        quantity: this.quantity - quantity,
        inventoryValue: inventoryValue - releasedCost,
      ),
    );
  }

  static void _requirePositive(Quantity value, String field) {
    if (!value.isPositive) {
      throw ArgumentError.value(value, field, 'must be positive');
    }
  }

  static int _floorRatio(BigInt numerator, BigInt denominator) {
    if (denominator <= BigInt.zero || numerator < BigInt.zero) {
      throw ArgumentError(
        'Ratio must have a non-negative numerator and positive denominator',
      );
    }
    final result = numerator ~/ denominator;
    if (result > BigInt.from(Money.maxMinorUnits)) {
      throw RangeError('Allocated cost exceeds the supported money bound');
    }
    return result.toInt();
  }
}

final class ExperimentalMwaIssue {
  const ExperimentalMwaIssue({
    required this.releasedCost,
    required this.remaining,
  });

  final Money releasedCost;
  final ExperimentalMwaState remaining;
}

