import 'dart:math';

import 'package:flutter/material.dart';

import 'app_colors.dart';

class PieChart extends StatelessWidget {
  final double paidPart;

  const PieChart({super.key, required this.paidPart});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: const Size(110, 110),
      painter: PiePainter(paidPart),
    );
  }
}

class PiePainter extends CustomPainter {
  final double paidPart;

  PiePainter(this.paidPart);

  @override
  void paint(Canvas canvas, Size size) {
    Rect area = Offset.zero & size;

    Paint tealPaint = Paint()..color = teal;
    Paint orangePaint = Paint()..color = orange;

    double start = -pi / 2;
    double paidAngle = 2 * pi * paidPart;
    double aidAngle = 2 * pi - paidAngle;

    canvas.drawArc(area, start, paidAngle, true, tealPaint);
    canvas.drawArc(area, start + paidAngle, aidAngle, true, orangePaint);
  }

  @override
  bool shouldRepaint(PiePainter oldDelegate) =>
      paidPart != oldDelegate.paidPart;
}
