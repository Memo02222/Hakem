import 'package:flutter/material.dart';
import 'dart:math' as math;

class HakeemLogo extends StatelessWidget {
  final double size;
  final Color? primaryColor;
  final Color? accentColor;

  const HakeemLogo({
    super.key,
    this.size = 100,
    this.primaryColor,
    this.accentColor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final pColor = primaryColor ?? theme.colorScheme.primary;
    final aColor = accentColor ?? theme.colorScheme.secondary;

    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _HakeemLogoPainter(
          primaryColor: pColor,
          accentColor: aColor,
        ),
      ),
    );
  }
}

class _HakeemLogoPainter extends CustomPainter {
  final Color primaryColor;
  final Color accentColor;

  _HakeemLogoPainter({
    required this.primaryColor,
    required this.accentColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    // Draw the outer geometric star (8-pointed)
    final outerPaint = Paint()
      ..color = accentColor.withOpacity(0.2)
      ..style = PaintingStyle.fill;

    final starPath = _createStarPath(center, radius, 8, radius * 0.8);
    canvas.drawPath(starPath, outerPaint);

    // Draw the primary geometric shape (Hexagon)
    final primaryPaint = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.05
      ..strokeCap = StrokeCap.round;

    final hexagonPath = _createStarPath(center, radius * 0.6, 6, radius * 0.6);
    canvas.drawPath(hexagonPath, primaryPaint);

    // Draw the central "H" stylized as a calligraphy stroke
    final calligraphyPaint = Paint()
      ..color = accentColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.08
      ..strokeCap = StrokeCap.round;

    final hPath = Path();
    hPath.moveTo(center.dx - radius * 0.2, center.dy - radius * 0.3);
    hPath.lineTo(center.dx - radius * 0.2, center.dy + radius * 0.3);
    hPath.moveTo(center.dx + radius * 0.2, center.dy - radius * 0.3);
    hPath.lineTo(center.dx + radius * 0.2, center.dy + radius * 0.3);
    hPath.moveTo(center.dx - radius * 0.2, center.dy);
    hPath.quadraticBezierTo(
      center.dx, 
      center.dy - radius * 0.1, 
      center.dx + radius * 0.2, 
      center.dy
    );

    canvas.drawPath(hPath, calligraphyPaint);

    // Add some "dots" for a manuscript feel
    final dotPaint = Paint()
      ..color = accentColor
      ..style = PaintingStyle.fill;

    canvas.drawCircle(Offset(center.dx, center.dy - radius * 0.5), size.width * 0.03, dotPaint);
  }

  Path _createStarPath(Offset center, double radius, int points, double innerRadius) {
    final path = Path();
    final angle = (math.pi * 2) / points;

    for (int i = 0; i < points; i++) {
      final x = center.dx + radius * math.cos(i * angle - math.pi / 2);
      final y = center.dy + radius * math.sin(i * angle - math.pi / 2);

      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }

      final nextX = center.dx + innerRadius * math.cos(i * angle + angle / 2 - math.pi / 2);
      final nextY = center.dy + innerRadius * math.sin(i * angle + angle / 2 - math.pi / 2);
      path.lineTo(nextX, nextY);
    }

    path.close();
    return path;
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
