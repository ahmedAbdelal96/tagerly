import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:tagerly/design_system/tokens/app_colors.dart';

double _contrast(Color foreground, Color background) {
  final foregroundLuminance = foreground.computeLuminance();
  final backgroundLuminance = background.computeLuminance();
  final lighter = foregroundLuminance > backgroundLuminance
      ? foregroundLuminance
      : backgroundLuminance;
  final darker = foregroundLuminance > backgroundLuminance
      ? backgroundLuminance
      : foregroundLuminance;
  return (lighter + 0.05) / (darker + 0.05);
}

void main() {
  test('identity and module token pairs meet readable contrast', () {
    expect(_contrast(AppColors.onPrimary, AppColors.primary), greaterThan(4.5));
    expect(
      _contrast(AppColors.onDarkForeground, AppColors.deepNavy),
      greaterThan(4.5),
    );
    expect(
      _contrast(AppColors.onDarkForeground, AppColors.primary),
      greaterThan(4.5),
    );
    for (final pair in <(Color, Color)>[
      (AppColors.salesOnContainer, AppColors.salesContainer),
      (AppColors.purchasesOnContainer, AppColors.purchasesContainer),
      (AppColors.collectionsOnContainer, AppColors.collectionsContainer),
      (AppColors.expensesOnContainer, AppColors.expensesContainer),
      (AppColors.returnsOnContainer, AppColors.returnsContainer),
      (AppColors.inventoryOnContainer, AppColors.inventoryContainer),
      (AppColors.accountsOnContainer, AppColors.accountsContainer),
    ]) {
      expect(_contrast(pair.$1, pair.$2), greaterThan(4.5));
    }
  });
}
