import '../money/money.dart';

/// Central Arabic-first number normalization, parsing, formatting, and bidi helpers.
abstract final class ArabicNumbers {
  static const String _arabicIndicDigits = '٠١٢٣٤٥٦٧٨٩';
  static const String _easternArabicDigits = '۰۱۲۳۴۵۶۷۸۹';

  /// Normalizes Arabic-Indic/Eastern-Arabic digits and decimal separators to ASCII.
  static String normalizeDigits(String input) {
    final buffer = StringBuffer();
    for (final rune in input.trim().runes) {
      final char = String.fromCharCode(rune);
      final arabicIdx = _arabicIndicDigits.indexOf(char);
      if (arabicIdx != -1) {
        buffer.write(arabicIdx);
        continue;
      }
      final easternIdx = _easternArabicDigits.indexOf(char);
      if (easternIdx != -1) {
        buffer.write(easternIdx);
        continue;
      }
      if (char == '٫' || char == ',') {
        // Treat Arabic decimal separator as '.'; ignore grouping commas only if followed by 3 digits?
        // For direct numeric input, ',' is rejected or treated as grouping if thousands;
        // '٫' is unambiguously the Arabic decimal separator.
        if (char == '٫') {
          buffer.write('.');
        }
        continue;
      }
      if (char == '٬' || char == ' ') {
        continue;
      }
      buffer.writeCharCode(rune);
    }
    return buffer.toString();
  }

  /// Parses user input into exact [Money] minor units (2 decimal places).
  ///
  /// Returns `null` for blank or invalid input (blank is never treated as zero).
  static Money? tryParseMoney(
    String raw, {
    bool allowNegative = false,
    int maxMinorUnits = Money.maxMinorUnits,
  }) {
    final normalized = normalizeDigits(raw);
    if (normalized.isEmpty) return null;

    final match = RegExp(r'^(-?)(\d+)(?:\.(\d{1,2}))?$').firstMatch(normalized);
    if (match == null) return null;

    final negative = match.group(1) == '-';
    if (negative && !allowNegative) return null;

    final wholePart = int.tryParse(match.group(2)!);
    if (wholePart == null) return null;

    final fracRaw = match.group(3) ?? '';
    final fracPadded = fracRaw.padRight(2, '0');
    final fracPart = int.tryParse(fracPadded) ?? 0;

    if (wholePart > maxMinorUnits ~/ 100) return null;
    final total = wholePart * 100 + fracPart;
    if (total > maxMinorUnits) return null;

    return Money(negative ? -total : total);
  }

  /// Parses user input into exact [Quantity] milli-units (up to 3 decimal places).
  ///
  /// Returns `null` for blank or invalid input (blank is never treated as zero).
  static Quantity? tryParseQuantity(
    String raw, {
    bool allowNegative = false,
    int maxMilliUnits = Quantity.maxMilliUnits,
  }) {
    final normalized = normalizeDigits(raw);
    if (normalized.isEmpty) return null;

    final match = RegExp(r'^(-?)(\d+)(?:\.(\d{1,3}))?$').firstMatch(normalized);
    if (match == null) return null;

    final negative = match.group(1) == '-';
    if (negative && !allowNegative) return null;

    final wholePart = int.tryParse(match.group(2)!);
    if (wholePart == null) return null;

    final fracRaw = match.group(3) ?? '';
    final fracPadded = fracRaw.padRight(3, '0');
    final fracPart = int.tryParse(fracPadded) ?? 0;

    if (wholePart > maxMilliUnits ~/ Quantity.scale) return null;
    final total = wholePart * Quantity.scale + fracPart;
    if (total > maxMilliUnits) return null;

    return Quantity(negative ? -total : total);
  }

  /// Formats [Money] with grouping separators and up to 2 decimal places.
  static String formatMoney(Money money, {String? currencyLabel}) {
    final negative = money.minorUnits < 0;
    final abs = money.minorUnits.abs();
    final whole = abs ~/ 100;
    final frac = abs % 100;
    final wholeFormatted = _groupThousands(whole);
    final fracFormatted = frac == 0
        ? ''
        : '.${frac.toString().padLeft(2, '0')}';
    final sign = negative ? '-' : '';
    final numberText = '$sign$wholeFormatted$fracFormatted';
    if (currencyLabel == null || currencyLabel.isEmpty) {
      return numberText;
    }
    return '$numberText $currencyLabel';
  }

  /// Formats [Quantity] without trailing fractional zeros when whole.
  static String formatQuantity(Quantity quantity) {
    final negative = quantity.milliUnits < 0;
    final abs = quantity.milliUnits.abs();
    final whole = abs ~/ Quantity.scale;
    final frac = abs % Quantity.scale;
    final wholeFormatted = _groupThousands(whole);
    final sign = negative ? '-' : '';
    if (frac == 0) {
      return '$sign$wholeFormatted';
    }
    final fracTrimmed = frac
        .toString()
        .padLeft(3, '0')
        .replaceFirst(RegExp(r'0+$'), '');
    return '$sign$wholeFormatted.$fracTrimmed';
  }

  /// Wraps LTR codes, phone numbers, and document IDs in Unicode LRI/PDI isolates.
  static String bidiIsolate(String value) => '\u2066$value\u2069';

  static String _groupThousands(int value) {
    final digits = value.toString();
    if (digits.length <= 3) return digits;
    final buffer = StringBuffer();
    for (var i = 0; i < digits.length; i++) {
      final remaining = digits.length - i;
      if (i > 0 && remaining % 3 == 0) {
        buffer.write(',');
      }
      buffer.write(digits[i]);
    }
    return buffer.toString();
  }
}
