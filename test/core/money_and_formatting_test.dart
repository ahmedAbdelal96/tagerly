import 'package:flutter_test/flutter_test.dart';
import 'package:tagerly/core/formatting/arabic_numbers.dart';
import 'package:tagerly/core/money/money.dart';

void main() {
  group('Money and Quantity exact arithmetic', () {
    test('adds and subtracts integer minor units exactly', () {
      const a = Money(12550);
      const b = Money(450);
      expect((a + b).minorUnits, 13000);
      expect((a - b).minorUnits, 12100);
    });

    test('throws RangeError on Money overflow', () {
      const max = Money(Money.maxMinorUnits);
      expect(() => max + const Money(1), throwsRangeError);
    });

    test('Quantity milli-units exact math', () {
      final q1 = Quantity.fromWhole(2);
      const q2 = Quantity(500);
      expect((q1 + q2).milliUnits, 2500);
      expect(ArabicNumbers.formatQuantity(q1 + q2), '2.5');
    });
  });

  group('ArabicNumbers parsing and formatting', () {
    test('normalizes Arabic-Indic digits and decimal separator', () {
      expect(ArabicNumbers.normalizeDigits('١٢٣٫٥٠'), '123.50');
      expect(ArabicNumbers.tryParseMoney('١٢٣٫٥٠'), const Money(12350));
      expect(ArabicNumbers.tryParseQuantity('٢٫٢٥'), const Quantity(2250));
    });

    test('accepts valid thousands grouping without silently accepting bad grouping', () {
      expect(ArabicNumbers.tryParseMoney('1,234'), const Money(123400));
      expect(ArabicNumbers.tryParseMoney('1,234.50'), const Money(123450));
      expect(ArabicNumbers.tryParseMoney('1,2'), isNull);
      expect(ArabicNumbers.tryParseMoney('١٬٢٣٤'), const Money(123400));
      expect(ArabicNumbers.tryParseMoney('١٬٢'), isNull);
    });

    test('blank input returns null and is never treated as zero', () {
      expect(ArabicNumbers.tryParseMoney(''), isNull);
      expect(ArabicNumbers.tryParseMoney('   '), isNull);
      expect(ArabicNumbers.tryParseQuantity(''), isNull);
    });

    test('rejects negative input unless explicitly allowed', () {
      expect(ArabicNumbers.tryParseMoney('-10'), isNull);
      expect(
        ArabicNumbers.tryParseMoney('-10', allowNegative: true),
        const Money(-1000),
      );
    });

    test('formats money with grouping and currency label', () {
      expect(
        ArabicNumbers.formatMoney(const Money(1450050), currencyLabel: 'ج.م'),
        '14,500.50 ج.م',
      );
    });

    test('wraps codes with Unicode LRI/PDI bidi isolates', () {
      expect(ArabicNumbers.bidiIsolate('INV-125'), '\u2066INV-125\u2069');
    });
  });
}
