import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_colors.dart';

/// The three button colors in the designs.
enum ButtonTone {
  /// Indigo with white text, such as "Log in".
  primary(AppColors.primary, AppColors.primaryEdge, AppColors.onPrimary),

  /// Yellow with dark text, such as "Sign up".
  accent(AppColors.accent, AppColors.accentEdge, AppColors.ink),

  /// Pale lilac with dark text, such as "Back".
  soft(AppColors.soft, AppColors.softEdge, AppColors.ink);

  const ButtonTone(this.fill, this.edge, this.text);

  final Color fill;
  final Color edge;
  final Color text;
}

/// The main full-width button used on every screen.
///
/// The login screens use the raised look with a dark bottom edge. Teacher and
/// student screens use the flat look: pass `raised: false`.
/// Pass `onPressed: null` to disable the button.
class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.tone = ButtonTone.primary,
    this.raised = true,
  });

  final String label;
  final VoidCallback? onPressed;
  final ButtonTone tone;
  final bool raised;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(14);
    return Semantics(
      button: true,
      enabled: onPressed != null,
      child: Opacity(
        opacity: onPressed == null ? 0.5 : 1,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: tone.fill,
            borderRadius: radius,
            boxShadow: [
              if (raised)
                BoxShadow(color: tone.edge, offset: const Offset(0, 4)),
            ],
          ),
          child: Material(
            type: MaterialType.transparency,
            child: InkWell(
              onTap: onPressed,
              borderRadius: radius,
              child: ConstrainedBox(
                constraints: const BoxConstraints(minHeight: 52),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  child: Center(
                    heightFactor: 1,
                    child: Text(
                      label,
                      textAlign: TextAlign.center,
                      style: Theme.of(context)
                          .textTheme
                          .labelLarge
                          ?.copyWith(color: tone.text),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
