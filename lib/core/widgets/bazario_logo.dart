import 'package:material_ui/material_ui.dart';

/// Custom geometric emblem for Bazario — Historic Market Life.
class BazarioLogo extends StatelessWidget {
  const BazarioLogo({super.key, this.size = 36});

  final double size;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _BazarioLogoPainter(
          primary: colorScheme.primary,
          secondary: colorScheme.secondary,
          container: colorScheme.primaryContainer,
        ),
      ),
    );
  }
}

class _BazarioLogoPainter extends CustomPainter {
  _BazarioLogoPainter({
    required this.primary,
    required this.secondary,
    required this.container,
  });

  final Color primary;
  final Color secondary;
  final Color container;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final bgPaint = Paint()..color = container;
    final rrect = RRect.fromRectAndRadius(
      Rect.fromLTWH(0, 0, w, h),
      Radius.circular(w * 0.28),
    );
    canvas.drawRRect(rrect, bgPaint);

    // Market dome / arch
    final domePaint = Paint()
      ..color = primary
      ..style = PaintingStyle.fill;

    final domePath = Path()
      ..moveTo(w * 0.2, h * 0.52)
      ..quadraticBezierTo(w * 0.5, h * 0.14, w * 0.8, h * 0.52)
      ..close();
    canvas.drawPath(domePath, domePaint);

    // Spire / finial on top of dome
    final spirePaint = Paint()
      ..color = secondary
      ..strokeWidth = w * 0.06
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(
      Offset(w * 0.5, h * 0.18),
      Offset(w * 0.5, h * 0.28),
      spirePaint,
    );

    // Market stall pillars & base
    final pillarPaint = Paint()
      ..color = primary
      ..strokeWidth = w * 0.08
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(
      Offset(w * 0.26, h * 0.54),
      Offset(w * 0.26, h * 0.78),
      pillarPaint,
    );
    canvas.drawLine(
      Offset(w * 0.74, h * 0.54),
      Offset(w * 0.74, h * 0.78),
      pillarPaint,
    );
    canvas.drawLine(
      Offset(w * 0.18, h * 0.78),
      Offset(w * 0.82, h * 0.78),
      pillarPaint,
    );

    // Saffron lantern dot inside the arch
    final lanternPaint = Paint()..color = secondary;
    canvas.drawCircle(Offset(w * 0.5, h * 0.62), w * 0.08, lanternPaint);
  }

  @override
  bool shouldRepaint(covariant _BazarioLogoPainter oldDelegate) {
    return oldDelegate.primary != primary ||
        oldDelegate.secondary != secondary ||
        oldDelegate.container != container;
  }
}
