import 'package:flutter/material.dart';

/// Centralized light-theme palette tokens for Tagerly (`docs/DESIGN_SYSTEM.md`).
///
/// Feature widgets must read colors from [Theme.of(context)] or
/// [TagerlySemanticColors], never hardcode hex values.
abstract final class AppColors {
  static const Color primary = Color(0xFF2563EB);
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color primaryPressed = Color(0xFF1D4ED8);
  static const Color primaryContainer = Color(0xFFDBEAFE);
  static const Color onPrimaryContainer = Color(0xFF1E40AF);

  static const Color deepNavy = Color(0xFF14243D);
  static const Color onDarkForeground = Color(0xFFFFFFFF);
  static const Color onDarkForegroundMuted = Color(0xFFEAF2FF);
  static const Color background = Color(0xFFF5F7FC);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceVariant = Color(0xFFF1F5F9);
  static const Color surfaceTint = Color(0xFFEFF6FF);

  static const Color textPrimary = Color(0xFF14243D);
  static const Color textSecondary = Color(0xFF64748B);
  static const Color textMutedOnTint = Color(0xFF475569);

  static const Color outline = Color(0xFFE2E8F0);
  static const Color outlineStrong = Color(0xFF94A3B8);

  static const Color sales = Color(0xFF2563EB);
  static const Color salesContainer = Color(0xFFEFF6FF);
  static const Color salesOnContainer = Color(0xFF1D4ED8);
  static const Color purchases = Color(0xFF7C3AED);
  static const Color purchasesContainer = Color(0xFFF5F3FF);
  static const Color purchasesOnContainer = Color(0xFF6D28D9);
  static const Color collections = Color(0xFF059669);
  static const Color collectionsContainer = Color(0xFFECFDF5);
  static const Color collectionsOnContainer = Color(0xFF047857);
  static const Color expenses = Color(0xFFD97706);
  static const Color expensesContainer = Color(0xFFFFF7ED);
  static const Color expensesOnContainer = Color(0xFF92400E);
  static const Color returns = Color(0xFFE11D48);
  static const Color returnsContainer = Color(0xFFFFF1F2);
  static const Color returnsOnContainer = Color(0xFFBE123C);
  static const Color inventory = Color(0xFF0891B2);
  static const Color inventoryContainer = Color(0xFFECFEFF);
  static const Color inventoryOnContainer = Color(0xFF0E7490);
  static const Color reconciliation = inventory;
  static const Color reconciliationContainer = inventoryContainer;
  static const Color reconciliationOnContainer = inventoryOnContainer;
  static const Color accounts = deepNavy;
  static const Color accountsContainer = Color(0xFFEEF2FF);
  static const Color accountsOnContainer = deepNavy;

  static const Color success = Color(0xFF15803D);
  static const Color successContainer = Color(0xFFECFDF3);

  static const Color warning = Color(0xFFB45309);
  static const Color warningContainer = Color(0xFFFFF4E5);

  static const Color danger = Color(0xFFB91C1C);
  static const Color dangerContainer = Color(0xFFFEF2F2);

  static const Color focus = primary;
}
