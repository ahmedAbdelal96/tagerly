import 'package:flutter/material.dart';

/// Centralized light-theme palette tokens for Tagerly (`docs/DESIGN_SYSTEM.md`).
///
/// Feature widgets must read colors from [Theme.of(context)] or
/// [TagerlySemanticColors], never hardcode hex values.
abstract final class AppColors {
  static const Color primary = Color(0xFF175CD3);
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color primaryPressed = Color(0xFF1246A0);
  static const Color primaryContainer = Color(0xFFEAF2FF);
  static const Color onPrimaryContainer = Color(0xFF1246A0);

  static const Color background = Color(0xFFF5F7FB);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceVariant = Color(0xFFEDF1F6);

  static const Color textPrimary = Color(0xFF152238);
  static const Color textSecondary = Color(0xFF65748B);
  static const Color textMutedOnTint = Color(0xFF49586C);

  static const Color outline = Color(0xFFC9D3E0);
  static const Color outlineStrong = Color(0xFF748297);

  static const Color success = Color(0xFF15803D);
  static const Color successContainer = Color(0xFFECFDF3);

  static const Color warning = Color(0xFFB45309);
  static const Color warningContainer = Color(0xFFFFF4E5);

  static const Color danger = Color(0xFFB91C1C);
  static const Color dangerContainer = Color(0xFFFEF2F2);

  static const Color focus = primary;
}
