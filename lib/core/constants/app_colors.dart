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
}
