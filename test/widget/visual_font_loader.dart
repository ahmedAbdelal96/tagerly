import 'package:flutter/services.dart';

/// Loads the app's local Cairo assets and Flutter's bundled Material icon font
/// for golden/test-binding captures.
///
/// The icon font is a Flutter SDK asset, not a production dependency. The
/// application still uses `uses-material-design` for Android packaging; this
/// helper closes the test-binding gap that renders icon codepoints as tofu
/// squares in screenshots.
Future<void> loadVisualTestFonts() async {
  final cairo = FontLoader('Cairo')
    ..addFont(rootBundle.load('assets/fonts/Cairo-Regular.ttf'))
    ..addFont(rootBundle.load('assets/fonts/Cairo-Medium.ttf'))
    ..addFont(rootBundle.load('assets/fonts/Cairo-SemiBold.ttf'))
    ..addFont(rootBundle.load('assets/fonts/Cairo-Bold.ttf'));
  await cairo.load();
  final icons = FontLoader('MaterialIcons')
    ..addFont(rootBundle.load('assets/fonts/MaterialIcons-Regular.otf'));
  await icons.load();
}
