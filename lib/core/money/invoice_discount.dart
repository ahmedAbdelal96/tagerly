import '../errors/app_error.dart';
import 'money.dart';

/// Shared exact invoice discount arithmetic for purchase and sale documents.
final class InvoiceDiscountMath {
  const InvoiceDiscountMath._();

  static int percentage({
    required int basisPoints,
    required int grossMinor,
    required String invalidCode,
    required String overflowCode,
  }) {
    if (basisPoints < 0 || basisPoints > 10000 || grossMinor < 0) {
      throw ValidationFailure(invalidCode);
    }
    final amount =
        BigInt.from(grossMinor) *
        BigInt.from(basisPoints) ~/
        BigInt.from(10000);
    if (amount > BigInt.from(Money.maxMinorUnits)) {
      throw ValidationFailure(overflowCode);
    }
    return amount.toInt();
  }

  static List<int> allocate({
    required List<int> grossLines,
    required int discountMinor,
    required String invalidCode,
  }) {
    if (grossLines.isEmpty || discountMinor < 0) {
      throw ValidationFailure(invalidCode);
    }
    final gross = grossLines.fold<int>(0, (sum, value) {
      final next = sum + value;
      if (value < 0 || next.abs() > Money.maxMinorUnits) {
        throw ValidationFailure(invalidCode);
      }
      return next;
    });
    if (discountMinor > gross) throw ValidationFailure(invalidCode);
    if (discountMinor == 0) return List<int>.filled(grossLines.length, 0);
    final result = List<int>.filled(grossLines.length, 0);
    final remainders = <(int, BigInt)>[];
    var allocated = 0;
    for (var index = 0; index < grossLines.length; index++) {
      final numerator =
          BigInt.from(grossLines[index]) * BigInt.from(discountMinor);
      final quotient = numerator ~/ BigInt.from(gross);
      result[index] = quotient.toInt();
      allocated += quotient.toInt();
      remainders.add((index, numerator % BigInt.from(gross)));
    }
    remainders.sort((a, b) {
      final order = b.$2.compareTo(a.$2);
      return order == 0 ? a.$1.compareTo(b.$1) : order;
    });
    for (var index = 0; index < discountMinor - allocated; index++) {
      result[remainders[index].$1]++;
    }
    return result;
  }
}
