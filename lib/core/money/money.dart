import 'package:flutter/foundation.dart';

/// Exact monetary value stored as integer minor units (e.g. piasters).
///
/// Never uses `double` for financial truth.
@immutable
final class Money implements Comparable<Money> {
  const Money(this.minorUnits);

  static const Money zero = Money(0);

  /// Maximum safe magnitude in Dart/SQLite 64-bit signed integer range.
  static const int maxMinorUnits = 900000000000000; // 9e12 EGP

  final int minorUnits;

  bool get isZero => minorUnits == 0;
  bool get isNegative => minorUnits < 0;
  bool get isPositive => minorUnits > 0;

  Money operator +(Money other) {
    final sum = minorUnits + other.minorUnits;
    if (sum.abs() > maxMinorUnits) {
      throw RangeError('Money overflow: $sum');
    }
    return Money(sum);
  }

  Money operator -(Money other) {
    final diff = minorUnits - other.minorUnits;
    if (diff.abs() > maxMinorUnits) {
      throw RangeError('Money overflow: $diff');
    }
    return Money(diff);
  }

  Money abs() => Money(minorUnits.abs());

  @override
  int compareTo(Money other) => minorUnits.compareTo(other.minorUnits);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Money && minorUnits == other.minorUnits;

  @override
  int get hashCode => minorUnits.hashCode;

  @override
  String toString() => 'Money($minorUnits)';
}

/// Exact fixed-point quantity stored in milli-units (`1000` == `1.000`).
///
/// Supports integer counts and up to 3 decimal places without `double`.
@immutable
final class Quantity implements Comparable<Quantity> {
  const Quantity(this.milliUnits);

  factory Quantity.fromWhole(int whole) {
    final value = whole * scale;
    if (value.abs() > maxMilliUnits) {
      throw RangeError('Quantity overflow: $value');
    }
    return Quantity(value);
  }

  static const int scale = 1000;
  static const int maxMilliUnits = 1000000000000; // 1e9 whole units
  static const Quantity zero = Quantity(0);
  static const Quantity one = Quantity(scale);

  final int milliUnits;

  bool get isZero => milliUnits == 0;
  bool get isNegative => milliUnits < 0;
  bool get isPositive => milliUnits > 0;

  Quantity operator +(Quantity other) {
    final sum = milliUnits + other.milliUnits;
    if (sum.abs() > maxMilliUnits) {
      throw RangeError('Quantity overflow: $sum');
    }
    return Quantity(sum);
  }

  Quantity operator -(Quantity other) {
    final diff = milliUnits - other.milliUnits;
    if (diff.abs() > maxMilliUnits) {
      throw RangeError('Quantity overflow: $diff');
    }
    return Quantity(diff);
  }

  @override
  int compareTo(Quantity other) => milliUnits.compareTo(other.milliUnits);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Quantity && milliUnits == other.milliUnits;

  @override
  int get hashCode => milliUnits.hashCode;

  @override
  String toString() => 'Quantity($milliUnits)';
}
