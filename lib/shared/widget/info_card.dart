import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_colors.dart';

/// The outlined card with a bold title and a smaller line under it.
///
/// Pass [color] for the tinted cards, such as `AppColors.cream`.
class InfoCard extends StatelessWidget {
  const InfoCard({
    super.key,
    required this.title,
    this.subtitle,
    this.color = AppColors.surface,
  });

  final String title;
  final String? subtitle;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final subtitle = this.subtitle;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border, width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: text.titleMedium),
          if (subtitle != null)
            Text(
              subtitle,
              style: text.bodyMedium?.copyWith(color: AppColors.mutedText),
            ),
        ],
      ),
    );
  }
}
