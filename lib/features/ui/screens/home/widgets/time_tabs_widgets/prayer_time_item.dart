import 'package:flutter/material.dart';

import '../../../../../../core/colors/islamic_app_colors.dart';
import '../../../../../../core/fonts/islami_app_fonts.dart';

class PrayerTimeItem extends StatelessWidget {
  final String name;
  final String time;
  final String period;
  final bool isSelected;

  const PrayerTimeItem({
    super.key,
    required this.name,
    required this.time,
    required this.period,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      width: double.infinity,
      height: isSelected ? 135 : 112,
      margin: const EdgeInsets.symmetric(horizontal: 2),
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 7),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            IslamicAppColors.blackColor,
            IslamicAppColors.brownColor.withValues(alpha: 0.85),
          ],
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: IslamiAppFonts.font16W700White,
          ),

          // const SizedBox(height: 3),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              time,
              style: IslamiAppFonts.font20W700White.copyWith(fontSize: 32),
            ),
          ),

          // const SizedBox(height: 2),
          Text(period, style: IslamiAppFonts.font16W700White),
        ],
      ),
    );
  }
}
