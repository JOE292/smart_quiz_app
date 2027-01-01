import 'package:material_ui/material_ui.dart';

/// Central color palette for the Smart Quiz App.
///
/// Every screen and widget should reference these constants instead of
/// hard-coding [Color] values, so the whole app can be re-skinned from
/// one place. [AppColors.seed] is the single source of truth for the
/// Material 3 color scheme built in `lib/app/theme.dart`.
abstract final class AppColors {
  // Brand
  /// Indigo seed used to generate the Material 3 color scheme.
  static const Color seed = Color(0xFF3F51B5);
  static const Color primary = Color(0xFF3F51B5);
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color secondary = Color(0xFF00897B);
  static const Color onSecondary = Color(0xFFFFFFFF);

  // Surfaces
  static const Color background = Color(0xFFFAFAFA);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color onSurface = Color(0xFF1C1B1F);
  static const Color surfaceVariant = Color(0xFFE8EAF6);
  static const Color onSurfaceVariant = Color(0xFF44474F);
  static const Color outline = Color(0xFF79747E);

  // Feedback
  static const Color error = Color(0xFFC62828);
  static const Color onError = Color(0xFFFFFFFF);
  static const Color success = Color(0xFF2E7D32);
  static const Color warning = Color(0xFFF9A825);
  static const Color info = Color(0xFF1565C0);

  // Functional accents
  static const Color teacher = Color(0xFF3F51B5);
  static const Color student = Color(0xFF00897B);
  static const Color liveActive = Color(0xFF2E7D32);
  static const Color liveOffline = Color(0xFF9E9E9E);

  // Smart Quiz screen designs. Edge colors are the darker line under a button.
  static const Color primaryEdge = Color(0xFF26337A);
  static const Color accent = Color(0xFFFFC93C);
  static const Color accentEdge = Color(0xFFC9970D);
  static const Color soft = Color(0xFFEEEEF8);
  static const Color softEdge = Color(0xFFC9C9DC);
  static const Color ink = Color(0xFF1E1B2E);
  static const Color border = Color(0xFFC9C9DC);
  static const Color hint = Color(0xFF757575);
  static const Color logoSlash = Color(0xFFF5A800);

  // Answer buttons A to D use accent, mint, coral and periwinkle.
  static const Color mint = Color(0xFF5ED3A7);
  static const Color coral = Color(0xFFFF9E85);
  static const Color periwinkle = Color(0xFFC6CBF5);

  // Teacher and student pages.
  static const Color pageTint = Color(0xFFF4F4FC);
  static const Color mutedText = Color(0xFF4F4A66);
  static const Color headerPurple = Color(0xFF6A4EC5);
  static const Color mintEdge = Color(0xFF3B9A79);
  static const Color coralEdge = Color(0xFFCC6D57);
  static const Color periwinkleEdge = Color(0xFF8E99CE);

  // Pale card backgrounds.
  static const Color cream = Color(0xFFFFF4D6);
  static const Color paleYellow = Color(0xFFFFE8A5);
  static const Color paleMint = Color(0xFFC8F1E1);
  static const Color paleCoral = Color(0xFFFED6CA);
}
