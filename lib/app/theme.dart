import 'package:material_ui/material_ui.dart';

import '../core/constants/app_colors.dart';

/// One place that defines how the whole app looks.
ThemeData buildAppTheme() {
  return ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(seedColor: AppColors.seed),
    inputDecorationTheme: const InputDecorationTheme(
      border: OutlineInputBorder(),
    ),
  );
}
