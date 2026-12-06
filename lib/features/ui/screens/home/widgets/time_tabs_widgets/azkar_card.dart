import 'package:flutter/material.dart';

import '../../../../../../core/colors/islamic_app_colors.dart';
import '../../../../../../core/fonts/islami_app_fonts.dart';

class AzkarCard extends StatelessWidget {
  final String title;
  final String image;

  const AzkarCard({super.key, required this.title, required this.image});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 295,
      padding: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: IslamicAppColors.blackColor,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: IslamicAppColors.primaryColor, width: 1.5),
      ),
      child: Column(
        children: [
          Expanded(
            child: Image.asset(
              image,
              fit: BoxFit.contain,
              width: double.infinity,
            ),
          ),
          Text(
            title,
            textAlign: TextAlign.center,
            style: IslamiAppFonts.font20W700White,
          ),
        ],
      ),
    );
  }
}
