import 'dart:math';

import 'package:flutter/material.dart';

import 'app_colors.dart';

// Draws a pie chart with two parts:
// teal   = what the student pays
// orange = what the financial aid saves
class PieChart extends StatelessWidget {
  // A number from 0 to 1. Example: 0.8 means the student pays 80%.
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

    double start = -pi / 2; // start at the top
    double paidAngle = 2 * pi * paidPart; // size of the teal part
    double aidAngle = 2 * pi - paidAngle; // the rest is orange

    canvas.drawArc(area, start, paidAngle, true, tealPaint);
    canvas.drawArc(area, start + paidAngle, aidAngle, true, orangePaint);
  }

  @override
  bool shouldRepaint(PiePainter oldDelegate) =>
      paidPart != oldDelegate.paidPart;
}
