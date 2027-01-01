import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_colors.dart';
import '../../shared/widget/app_logo.dart';

/// Shown for a moment at startup while the app checks who is logged in.
class LoadingScreen extends StatelessWidget {
  const LoadingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: AppColors.primary,
      body: Center(child: AppLogo()),
    );
  }
}
