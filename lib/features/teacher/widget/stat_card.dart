import 'package:material_ui/material_ui.dart';

/// A tinted card with a big number, such as "6 Quizzes".
class StatCard extends StatelessWidget {
  const StatCard({
    super.key,
    required this.value,
    required this.label,
    required this.color,
  });

  final String value;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 11),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16),
      ),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Column(
          children: [
            Text(value, style: text.headlineSmall?.copyWith(fontSize: 28)),
            Text(label, style: text.labelMedium?.copyWith(fontSize: 13)),
          ],
        ),
      ),
    );
  }
}
