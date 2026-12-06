import 'package:flutter/material.dart';

class PrayerHeaderPainter extends CustomPainter {
  final Color color;

  PrayerHeaderPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    canvas.save();

    canvas.scale(size.width / 390, size.height / 301);

    // Left curve
    final leftPath = Path()
      ..moveTo(51, 76)
      ..lineTo(110, 76)
      ..cubicTo(109.833, 76, 109.5, 65.8, 109.5, 25)
      ..cubicTo(109.5, 61.0255, 70.5, 74.0106, 51, 76)
      ..close();

    canvas.drawPath(leftPath, paint);

    // Right curve
    final rightPath = Path()
      ..moveTo(333, 76)
      ..lineTo(274, 76)
      ..cubicTo(274.167, 76, 274.5, 65.8, 274.5, 25)
      ..cubicTo(274.5, 61.0255, 313.5, 74.0106, 333, 76)
      ..close();

    canvas.drawPath(rightPath, paint);

    // Center top shape
    final centerPath = Path()
      ..moveTo(109, 30)
      ..cubicTo(109, 13.4315, 122.431, 0, 139, 0)
      ..lineTo(245, 0)
      ..cubicTo(261.569, 0, 275, 13.4315, 275, 30)
      ..lineTo(275, 90)
      ..lineTo(109, 90)
      ..close();

    canvas.drawPath(centerPath, paint);

    // Main golden body
    final bodyPath = Path()
      ..moveTo(0, 106)
      ..cubicTo(0, 89.4315, 13.4315, 76, 30, 76)
      ..lineTo(360, 76)
      ..cubicTo(376.569, 76, 390, 89.4315, 390, 106)
      ..lineTo(390, 261)
      ..cubicTo(390, 283.091, 372.091, 301, 350, 301)
      ..lineTo(40, 301)
      ..cubicTo(17.9086, 301, 0, 283.091, 0, 261)
      ..close();

    canvas.drawPath(bodyPath, paint);

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant PrayerHeaderPainter oldDelegate) {
    return oldDelegate.color != color;
  }
}
