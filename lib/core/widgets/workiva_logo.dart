import 'package:material_ui/material_ui.dart';

/// Custom geometric emblem for Workiva — Neighbourhood Workshop Coordination.
class WorkivaLogo extends StatelessWidget {
  const WorkivaLogo({super.key, this.size = 36});

  final double size;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _WorkivaLogoPainter(
          primary: colorScheme.primary,
          secondary: colorScheme.secondary,
          container: colorScheme.primaryContainer,
        ),
      ),
    );
  }
}

class _WorkivaLogoPainter extends CustomPainter {
  _WorkivaLogoPainter({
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
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(0, 0, w, h),
        Radius.circular(w * 0.28),
      ),
      bgPaint,
    );

    // Workshop roof chevron
    final roofPaint = Paint()
      ..color = primary
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.09
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final roofPath = Path()
      ..moveTo(w * 0.18, h * 0.48)
      ..lineTo(w * 0.5, h * 0.22)
      ..lineTo(w * 0.82, h * 0.48);
    canvas.drawPath(roofPath, roofPaint);

    // Two connected community nodes under the roof
    final nodePaint = Paint()..color = secondary;
    canvas.drawCircle(Offset(w * 0.36, h * 0.66), w * 0.09, nodePaint);
    canvas.drawCircle(Offset(w * 0.64, h * 0.66), w * 0.09, nodePaint);

    final linkPaint = Paint()
      ..color = primary
      ..strokeWidth = w * 0.07
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(
      Offset(w * 0.42, h * 0.66),
      Offset(w * 0.58, h * 0.66),
      linkPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _WorkivaLogoPainter oldDelegate) {
    return oldDelegate.primary != primary ||
        oldDelegate.secondary != secondary ||
        oldDelegate.container != container;
  }
}
