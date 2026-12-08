import 'package:flutter/material.dart';

import '../tokens/app_colors.dart';
import '../tokens/app_spacing.dart';

@immutable
class TagerlyModuleColor {
  const TagerlyModuleColor({
    required this.accent,
    required this.container,
    required this.onContainer,
  });

  final Color accent;
  final Color container;
  final Color onContainer;

  TagerlyModuleColor lerp(TagerlyModuleColor other, double t) {
    return TagerlyModuleColor(
      accent: Color.lerp(accent, other.accent, t)!,
      container: Color.lerp(container, other.container, t)!,
      onContainer: Color.lerp(onContainer, other.onContainer, t)!,
    );
  }
}

/// Semantic status and surface tokens exposed via [ThemeExtension].
@immutable
class TagerlySemanticColors extends ThemeExtension<TagerlySemanticColors> {
  const TagerlySemanticColors({
    required this.success,
    required this.successContainer,
    required this.warning,
    required this.warningContainer,
    required this.danger,
    required this.dangerContainer,
    required this.textPrimary,
    required this.textSecondary,
    required this.textMutedOnTint,
    required this.outlineStrong,
    required this.sales,
    required this.purchases,
    required this.collections,
    required this.expenses,
    required this.returns,
    required this.inventory,
    required this.reconciliation,
    required this.accounts,
  });

  static const light = TagerlySemanticColors(
    success: AppColors.success,
    successContainer: AppColors.successContainer,
    warning: AppColors.warning,
    warningContainer: AppColors.warningContainer,
    danger: AppColors.danger,
    dangerContainer: AppColors.dangerContainer,
    textPrimary: AppColors.textPrimary,
    textSecondary: AppColors.textSecondary,
    textMutedOnTint: AppColors.textMutedOnTint,
    outlineStrong: AppColors.outlineStrong,
    sales: TagerlyModuleColor(
      accent: AppColors.sales,
      container: AppColors.salesContainer,
      onContainer: AppColors.salesOnContainer,
    ),
    purchases: TagerlyModuleColor(
      accent: AppColors.purchases,
      container: AppColors.purchasesContainer,
      onContainer: AppColors.purchasesOnContainer,
    ),
    collections: TagerlyModuleColor(
      accent: AppColors.collections,
      container: AppColors.collectionsContainer,
      onContainer: AppColors.collectionsOnContainer,
    ),
    expenses: TagerlyModuleColor(
      accent: AppColors.expenses,
      container: AppColors.expensesContainer,
      onContainer: AppColors.expensesOnContainer,
    ),
    returns: TagerlyModuleColor(
      accent: AppColors.returns,
      container: AppColors.returnsContainer,
      onContainer: AppColors.returnsOnContainer,
    ),
    inventory: TagerlyModuleColor(
      accent: AppColors.inventory,
      container: AppColors.inventoryContainer,
      onContainer: AppColors.inventoryOnContainer,
    ),
    reconciliation: TagerlyModuleColor(
      accent: AppColors.reconciliation,
      container: AppColors.reconciliationContainer,
      onContainer: AppColors.reconciliationOnContainer,
    ),
    accounts: TagerlyModuleColor(
      accent: AppColors.accounts,
      container: AppColors.accountsContainer,
      onContainer: AppColors.accountsOnContainer,
    ),
  );

  final Color success;
  final Color successContainer;
  final Color warning;
  final Color warningContainer;
  final Color danger;
  final Color dangerContainer;
  final Color textPrimary;
  final Color textSecondary;
  final Color textMutedOnTint;
  final Color outlineStrong;
  final TagerlyModuleColor sales;
  final TagerlyModuleColor purchases;
  final TagerlyModuleColor collections;
  final TagerlyModuleColor expenses;
  final TagerlyModuleColor returns;
  final TagerlyModuleColor inventory;
  final TagerlyModuleColor reconciliation;
  final TagerlyModuleColor accounts;

  @override
  TagerlySemanticColors copyWith({
    Color? success,
    Color? successContainer,
    Color? warning,
    Color? warningContainer,
    Color? danger,
    Color? dangerContainer,
    Color? textPrimary,
    Color? textSecondary,
    Color? textMutedOnTint,
    Color? outlineStrong,
    TagerlyModuleColor? sales,
    TagerlyModuleColor? purchases,
    TagerlyModuleColor? collections,
    TagerlyModuleColor? expenses,
    TagerlyModuleColor? returns,
    TagerlyModuleColor? inventory,
    TagerlyModuleColor? reconciliation,
    TagerlyModuleColor? accounts,
  }) {
    return TagerlySemanticColors(
      success: success ?? this.success,
      successContainer: successContainer ?? this.successContainer,
      warning: warning ?? this.warning,
      warningContainer: warningContainer ?? this.warningContainer,
      danger: danger ?? this.danger,
      dangerContainer: dangerContainer ?? this.dangerContainer,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textMutedOnTint: textMutedOnTint ?? this.textMutedOnTint,
      outlineStrong: outlineStrong ?? this.outlineStrong,
      sales: sales ?? this.sales,
      purchases: purchases ?? this.purchases,
      collections: collections ?? this.collections,
      expenses: expenses ?? this.expenses,
      returns: returns ?? this.returns,
      inventory: inventory ?? this.inventory,
      reconciliation: reconciliation ?? this.reconciliation,
      accounts: accounts ?? this.accounts,
    );
  }

  @override
  TagerlySemanticColors lerp(
    covariant ThemeExtension<TagerlySemanticColors>? other,
    double t,
  ) {
    if (other is! TagerlySemanticColors) return this;
    return TagerlySemanticColors(
      success: Color.lerp(success, other.success, t)!,
      successContainer: Color.lerp(
        successContainer,
        other.successContainer,
        t,
      )!,
      warning: Color.lerp(warning, other.warning, t)!,
      warningContainer: Color.lerp(
        warningContainer,
        other.warningContainer,
        t,
      )!,
      danger: Color.lerp(danger, other.danger, t)!,
      dangerContainer: Color.lerp(dangerContainer, other.dangerContainer, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textMutedOnTint: Color.lerp(textMutedOnTint, other.textMutedOnTint, t)!,
      outlineStrong: Color.lerp(outlineStrong, other.outlineStrong, t)!,
      sales: sales.lerp(other.sales, t),
      purchases: purchases.lerp(other.purchases, t),
      collections: collections.lerp(other.collections, t),
      expenses: expenses.lerp(other.expenses, t),
      returns: returns.lerp(other.returns, t),
      inventory: inventory.lerp(other.inventory, t),
      reconciliation: reconciliation.lerp(other.reconciliation, t),
      accounts: accounts.lerp(other.accounts, t),
    );
  }
}

extension TagerlyThemeContext on BuildContext {
  TagerlySemanticColors get semanticColors =>
      Theme.of(this).extension<TagerlySemanticColors>() ??
      TagerlySemanticColors.light;
}

/// Centralized Material 3 theme builder for Tagerly.
abstract final class TagerlyTheme {
  static const String fontFamily = 'Cairo';

  static ThemeData light() {
    const colorScheme = ColorScheme(
      brightness: Brightness.light,
      primary: AppColors.primary,
      onPrimary: AppColors.onPrimary,
      primaryContainer: AppColors.primaryContainer,
      onPrimaryContainer: AppColors.onPrimaryContainer,
      secondary: AppColors.collections,
      onSecondary: AppColors.onPrimary,
      secondaryContainer: AppColors.surfaceVariant,
      onSecondaryContainer: AppColors.textPrimary,
      tertiary: AppColors.purchases,
      onTertiary: AppColors.onPrimary,
      tertiaryContainer: AppColors.warningContainer,
      onTertiaryContainer: AppColors.warning,
      error: AppColors.danger,
      onError: AppColors.onPrimary,
      errorContainer: AppColors.dangerContainer,
      onErrorContainer: AppColors.danger,
      surface: AppColors.surface,
      onSurface: AppColors.textPrimary,
      surfaceContainerLowest: AppColors.surface,
      surfaceContainerLow: AppColors.background,
      surfaceContainer: AppColors.surfaceVariant,
      surfaceContainerHigh: AppColors.surfaceVariant,
      surfaceContainerHighest: AppColors.outline,
      onSurfaceVariant: AppColors.textSecondary,
      outline: AppColors.outlineStrong,
      outlineVariant: AppColors.outline,
      shadow: Color(0x1414243D),
      scrim: Color(0x52152238),
      inverseSurface: AppColors.textPrimary,
      onInverseSurface: AppColors.surface,
      inversePrimary: Color(0xFF93C5FD),
    );

    const textTheme = TextTheme(
      displaySmall: TextStyle(
        fontFamily: fontFamily,
        fontSize: 30,
        fontWeight: FontWeight.w700,
        height: 1.35,
        color: AppColors.textPrimary,
        fontFeatures: [FontFeature.tabularFigures()],
      ),
      headlineSmall: TextStyle(
        fontFamily: fontFamily,
        fontSize: 22,
        fontWeight: FontWeight.w700,
        height: 1.4,
        color: AppColors.textPrimary,
      ),
      titleLarge: TextStyle(
        fontFamily: fontFamily,
        fontSize: 18,
        fontWeight: FontWeight.w700,
        height: 1.45,
        color: AppColors.textPrimary,
      ),
      titleMedium: TextStyle(
        fontFamily: fontFamily,
        fontSize: 16,
        fontWeight: FontWeight.w600,
        height: 1.45,
        color: AppColors.textPrimary,
      ),
      bodyLarge: TextStyle(
        fontFamily: fontFamily,
        fontSize: 16,
        fontWeight: FontWeight.w400,
        height: 1.5,
        color: AppColors.textPrimary,
      ),
      bodyMedium: TextStyle(
        fontFamily: fontFamily,
        fontSize: 14,
        fontWeight: FontWeight.w400,
        height: 1.5,
        color: AppColors.textSecondary,
      ),
      labelLarge: TextStyle(
        fontFamily: fontFamily,
        fontSize: 16,
        fontWeight: FontWeight.w700,
        height: 1.3,
        color: AppColors.onPrimary,
      ),
      labelSmall: TextStyle(
        fontFamily: fontFamily,
        fontSize: 12,
        fontWeight: FontWeight.w500,
        height: 1.4,
        color: AppColors.textSecondary,
      ),
    );

    final inputBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(AppSpacing.radiusMedium),
      borderSide: const BorderSide(color: AppColors.outlineStrong, width: 1.2),
    );

    return ThemeData(
      useMaterial3: true,
      fontFamily: fontFamily,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.background,
      textTheme: textTheme,
      extensions: const [TagerlySemanticColors.light],
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        toolbarHeight: 64,
        titleTextStyle: TextStyle(
          fontFamily: fontFamily,
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: AppColors.textPrimary,
        ),
      ),
      cardTheme: CardThemeData(
        color: AppColors.surface,
        elevation: 1,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusLarge),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.surface,
        constraints: const BoxConstraints(minHeight: AppSpacing.inputMinHeight),
        contentPadding: const EdgeInsetsDirectional.symmetric(
          horizontal: AppSpacing.s16,
          vertical: AppSpacing.s12,
        ),
        border: inputBorder,
        enabledBorder: inputBorder,
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusMedium),
          borderSide: const BorderSide(color: AppColors.focus, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusMedium),
          borderSide: const BorderSide(color: AppColors.danger, width: 1.5),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusMedium),
          borderSide: const BorderSide(color: AppColors.danger, width: 2),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusMedium),
          borderSide: const BorderSide(color: AppColors.outline),
        ),
        labelStyle: const TextStyle(
          fontFamily: fontFamily,
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: AppColors.textSecondary,
        ),
        hintStyle: const TextStyle(
          fontFamily: fontFamily,
          fontSize: 15,
          color: AppColors.textSecondary,
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(
            AppSpacing.minTouchTarget,
            AppSpacing.primaryActionHeight,
          ),
          padding: const EdgeInsetsDirectional.symmetric(
            horizontal: AppSpacing.s20,
            vertical: AppSpacing.s12,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSpacing.radiusMedium),
          ),
          textStyle: const TextStyle(
            fontFamily: fontFamily,
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(
            AppSpacing.minTouchTarget,
            AppSpacing.minTouchTarget,
          ),
          padding: const EdgeInsetsDirectional.symmetric(
            horizontal: AppSpacing.s16,
            vertical: AppSpacing.s12,
          ),
          side: const BorderSide(color: AppColors.outlineStrong),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSpacing.radiusMedium),
          ),
          textStyle: const TextStyle(
            fontFamily: fontFamily,
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: AppColors.surface,
        indicatorColor: AppColors.primaryContainer,
        elevation: 1,
        height: 68,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return TextStyle(
            fontFamily: fontFamily,
            fontSize: 12,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            color: selected
                ? AppColors.onPrimaryContainer
                : AppColors.textSecondary,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(
            size: 24,
            color: selected ? AppColors.primary : AppColors.textSecondary,
          );
        }),
      ),
      dividerTheme: const DividerThemeData(
        color: AppColors.outline,
        thickness: 1,
        space: 1,
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.textPrimary,
        contentTextStyle: const TextStyle(
          fontFamily: fontFamily,
          fontSize: 14,
          color: AppColors.surface,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusMedium),
        ),
      ),
    );
  }
}
