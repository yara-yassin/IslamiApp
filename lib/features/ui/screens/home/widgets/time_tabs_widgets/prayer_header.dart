import 'package:flutter/material.dart';
import 'package:islami_app/core/colors/islamic_app_colors.dart';

import 'prayer_painter.dart';

class PrayerHeader extends StatelessWidget {
  final Widget child;

  const PrayerHeader({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 370 / 301,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Brown base container
          Container(
            decoration: BoxDecoration(
              color: IslamicAppColors.brownColor,
              borderRadius: BorderRadius.circular(40),
            ),
          ),

          // Golden SVG shape
          CustomPaint(
            painter: PrayerHeaderPainter(color: IslamicAppColors.primaryColor),
          ),

          // Header content
          child,
        ],
      ),
    );
  }
}
