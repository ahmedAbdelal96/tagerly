/// Centralized spacing, radius, touch-target, and motion tokens.
abstract final class AppSpacing {
  static const double s4 = 4;
  static const double s8 = 8;
  static const double s12 = 12;
  static const double s16 = 16;
  static const double s20 = 20;
  static const double s24 = 24;
  static const double s32 = 32;

  static const double gutter = s16;
  static const double narrowGutter = s12;

  static const double radiusSmall = 8;
  static const double radiusMedium = 12;
  static const double radiusLarge = 16;

  static const double minTouchTarget = 48;
  static const double primaryActionHeight = 52;
  static const double inputMinHeight = 52;

  static const double narrowBreakpoint = 340;

  static const Duration fastMotion = Duration(milliseconds: 150);
}
