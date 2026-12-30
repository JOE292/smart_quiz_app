import 'package:material_ui/material_ui.dart';

/// Central text styles for the Smart Quiz App, taken from the screen designs.
///
/// `lib/app/theme.dart` applies these to the whole app, so screens should use
/// `Theme.of(context).textTheme.titleMedium` and similar instead of writing
/// their own font sizes. Colors are left out on purpose: the theme fills them.
abstract final class AppTypography {
  static const String fontFamily = 'Nunito';

  static const TextTheme textTheme = TextTheme(
    // Big numbers: join code, timer and score.
    displaySmall: TextStyle(
      fontSize: 40,
      fontWeight: FontWeight.w900,
      height: 1.36,
      letterSpacing: 0,
    ),

    // Titles on the welcome and login screens.
    headlineMedium: TextStyle(
      fontSize: 34,
      fontWeight: FontWeight.w900,
      height: 1.36,
      letterSpacing: 0,
    ),

    // Titles in the blue bar on teacher and student screens.
    headlineSmall: TextStyle(
      fontSize: 24,
      fontWeight: FontWeight.w900,
      height: 1.36,
      letterSpacing: 0,
    ),

    // Section headings, then card titles and questions.
    titleLarge: TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.w700,
      height: 1.36,
      letterSpacing: 0,
    ),
    titleMedium: TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.w700,
      height: 1.36,
      letterSpacing: 0,
    ),

    // Normal text.
    bodyLarge: TextStyle(fontSize: 16, height: 1.36, letterSpacing: 0),
    bodyMedium: TextStyle(fontSize: 14, height: 1.36, letterSpacing: 0),

    // Buttons, then labels above text fields.
    labelLarge: TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.w700,
      height: 1.36,
      letterSpacing: 0,
    ),
    labelMedium: TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w700,
      height: 1.36,
      letterSpacing: 0,
    ),
  );
}
