import 'package:flutter/material.dart';

import '../../../../../../core/colors/islamic_app_colors.dart';
import '../../../../../../core/fonts/islami_app_fonts.dart';
import '../../../../../../data/azkar_data.dart';
import 'azkar_card.dart';

class AzkarSection extends StatelessWidget {
  const AzkarSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Azkar',
          style: IslamiAppFonts.font24W700Primary.copyWith(
            color: IslamicAppColors.whiteColor,
          ),
        ),

        const SizedBox(height: 18),

        SizedBox(
          height: 295,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            itemCount: AzkarData.azkarList.length,
            separatorBuilder: (context, index) => const SizedBox(width: 18),
            itemBuilder: (context, index) {
              final azkar = AzkarData.azkarList[index];

              return SizedBox(
                width: 180,
                child: AzkarCard(
                  title: azkar['title']!,
                  image: azkar['image']!,
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
