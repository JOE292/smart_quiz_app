import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_colors.dart';
import 'app_logo.dart';

/// The blue title bar with the logo, used on teacher and student pages.
class PageHeader extends StatelessWidget {
  const PageHeader({super.key, required this.title, this.onLogoTap});

  final String title;

  /// Home pages use this to open the account panel.
  final VoidCallback? onLogoTap;

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: ColoredBox(
        color: AppColors.primary,
        child: SafeArea(
          bottom: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
            child: Row(
              children: [
                GestureDetector(
                  onTap: onLogoTap,
                  child: const AppLogo(size: 32),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    title,
                    style: Theme.of(context)
                        .textTheme
                        .headlineSmall
                        ?.copyWith(color: AppColors.onPrimary),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
