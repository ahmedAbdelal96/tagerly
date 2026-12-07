import '../../core/money/money.dart';

/// Exact perpetual moving-weighted-average inventory pool.
///
/// The pool stores only quantity and carrying value. Its average is derived
/// from the ratio at the point of use; a rounded unit cost is never persisted
/// and never reused for a later transaction. Outbound allocation uses floor
/// division for partial issues and consumes the full remainder on depletion.
final class MwaCostPool {
  const MwaCostPool({required this.quantity, required this.carryingValue});

  static const MwaCostPool empty = MwaCostPool(
    quantity: Quantity.zero,
    carryingValue: Money.zero,
  );

  final Quantity quantity;
  final Money carryingValue;

  MwaCostPool receive({
    required Quantity quantity,
    required Money carryingValue,
  }) {
    _requirePositive(quantity, 'quantity');
    if (carryingValue.isNegative) {
      throw ArgumentError.value(
        carryingValue,
        'carryingValue',
        'must not be negative',
      );
    }
    return MwaCostPool(
      quantity: this.quantity + quantity,
      carryingValue: this.carryingValue + carryingValue,
    );
  }

  MwaIssue issue(Quantity quantity) {
    _requirePositive(quantity, 'quantity');
    if (this.quantity.isZero || quantity.compareTo(this.quantity) > 0) {
      throw StateError('insufficient_stock');
    }

    final released = quantity == this.quantity
        ? carryingValue.minorUnits
        : _floorRatio(
            BigInt.from(carryingValue.minorUnits) *
                BigInt.from(quantity.milliUnits),
            BigInt.from(this.quantity.milliUnits),
          );
    final remainingQuantity = this.quantity - quantity;
    final remainingValue = carryingValue - Money(released);
    if (remainingQuantity.isZero && !remainingValue.isZero) {
      throw StateError('mwa_conservation_failure');
    }
    return MwaIssue(
      releasedCost: Money(released),
      remaining: MwaCostPool(
        quantity: remainingQuantity,
        carryingValue: remainingValue,
      ),
    );
  }

  static void _requirePositive(Quantity value, String field) {
    if (!value.isPositive) {
      throw ArgumentError.value(value, field, 'must be positive');
    }
  }

  static int _floorRatio(BigInt numerator, BigInt denominator) {
    if (numerator < BigInt.zero || denominator <= BigInt.zero) {
      throw ArgumentError('ratio must be non-negative over positive');
    }
    final result = numerator ~/ denominator;
    if (result > BigInt.from(Money.maxMinorUnits)) {
      throw RangeError('mwa_cost_overflow');
    }
    return result.toInt();
  }
}

final class MwaIssue {
  const MwaIssue({required this.releasedCost, required this.remaining});

  final Money releasedCost;
  final MwaCostPool remaining;
}
