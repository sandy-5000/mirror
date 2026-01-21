import 'package:flutter/material.dart';

class DottedLinePainter extends CustomPainter {
  static const double dashHeight = 5;
  static const double dashSpace = 3;

  static const double verticalPadding = 40;
  static const double circleRadius = 4;

  @override
  void paint(Canvas canvas, Size size) {
    final linePaint = Paint()
      ..color = Colors.white
      ..strokeWidth = size.width;

    final circlePaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    final topY = verticalPadding;
    final bottomY = size.height - verticalPadding;

    canvas.drawCircle(Offset(0, topY), circleRadius, circlePaint);
    canvas.drawCircle(Offset(0, bottomY), circleRadius, circlePaint);

    double startY = topY + circleRadius * 2;
    final endY = bottomY - circleRadius * 2;

    while (startY + dashHeight < endY) {
      canvas.drawLine(
        Offset(0, startY),
        Offset(0, startY + dashHeight),
        linePaint,
      );
      startY += dashHeight + dashSpace;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class DottedLine extends StatelessWidget {
  const DottedLine({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(1, MediaQuery.of(context).size.height),
      painter: DottedLinePainter(),
    );
  }
}
