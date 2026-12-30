import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_colors.dart';

/// The Smart Quiz logo: a `</>` code symbol on a white tile.
///
/// Login screens use the default size. Use `size: 32` in the blue title bar
/// of teacher and student screens.
class AppLogo extends StatelessWidget {
  const AppLogo({super.key, this.size = 64});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Smart Quiz logo',
      image: true,
      child: CustomPaint(
        size: Size.square(size),
        painter: const _LogoPainter(),
      ),
    );
  }
}

class _LogoPainter extends CustomPainter {
  const _LogoPainter();

  @override
  void paint(Canvas canvas, Size size) {
    // The logo is drawn on a 64 x 64 grid, then scaled to the real size.
    canvas.scale(size.width / 64);

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(0, 0, 64, 64),
        const Radius.circular(16),
      ),
      Paint()..color = AppColors.surface,
    );

    final stroke = Paint()
      ..color = AppColors.primary
      ..style = PaintingStyle.stroke
      ..strokeWidth = 5.6
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final brackets = Path()
      ..moveTo(21.8, 20.7)
      ..lineTo(10.3, 32.1)
      ..lineTo(21.8, 43.5)
      ..moveTo(42.3, 20.7)
      ..lineTo(53.8, 32.1)
      ..lineTo(42.3, 43.5);
    canvas.drawPath(brackets, stroke);

    canvas.drawLine(
      const Offset(36.7, 16),
      const Offset(27.4, 48.1),
      stroke..color = AppColors.logoSlash,
    );
  }

  @override
  bool shouldRepaint(_LogoPainter oldDelegate) => false;
}
