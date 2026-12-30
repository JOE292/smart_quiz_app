import 'package:material_ui/material_ui.dart';

/// Central text styles for the Smart Quiz App.
///
/// `lib/app/theme.dart` applies these to the whole app, so screens should use
/// `Theme.of(context).textTheme.titleLarge` and similar instead of writing
/// their own font sizes. Colors are left out on purpose: the theme fills them.
abstract final class AppTypography {
  static const TextTheme textTheme = TextTheme(
    // Big numbers, such as the score on the results screen.
    displaySmall: TextStyle(fontSize: 40, fontWeight: FontWeight.w800),

    // App name and main screen titles.
    headlineMedium: TextStyle(fontSize: 30, fontWeight: FontWeight.w800),
    headlineSmall: TextStyle(fontSize: 24, fontWeight: FontWeight.w700),

    // App bars, section headings and card titles.
    titleLarge: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
    titleMedium: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),

    // Questions, answers and normal text.
    bodyLarge: TextStyle(fontSize: 16, height: 1.5),
    bodyMedium: TextStyle(fontSize: 14, height: 1.4),

    // Buttons and small labels.
    labelLarge: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
    labelMedium: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
  );
}
