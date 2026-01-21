import 'package:flutter/material.dart';

class StraightLinePainter extends CustomPainter {
  final double offset;

  StraightLinePainter({required this.offset});

  static const double verticalPadding = 100;
  static const double circleRadius = 4;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..strokeWidth = 1.0
      ..style = PaintingStyle.stroke;

    final topY = verticalPadding;
    final bottomY = size.height - verticalPadding;

    final leftCenterX = size.width / 2;
    final leftX = leftCenterX - offset;
    canvas.drawLine(Offset(leftX, topY), Offset(leftX, bottomY), paint);

    final rightCenterX = (size.width + 1) / 2;
    final rightX = rightCenterX + offset;
    canvas.drawLine(Offset(rightX, topY), Offset(rightX, bottomY), paint);

    final circlePaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    canvas.drawCircle(Offset(leftX, topY), circleRadius, circlePaint);
    canvas.drawCircle(Offset(rightX, topY), circleRadius, circlePaint);

    canvas.drawCircle(Offset(leftX, bottomY), circleRadius, circlePaint);
    canvas.drawCircle(Offset(rightX, bottomY), circleRadius, circlePaint);
  }

  @override
  bool shouldRepaint(covariant StraightLinePainter oldDelegate) {
    return oldDelegate.offset != offset;
  }
}

class StraightLine extends StatelessWidget {
  final double offset;

  const StraightLine({super.key, required this.offset});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(
        MediaQuery.of(context).size.width,
        MediaQuery.of(context).size.height,
      ),
      painter: StraightLinePainter(offset: offset),
    );
  }
}
