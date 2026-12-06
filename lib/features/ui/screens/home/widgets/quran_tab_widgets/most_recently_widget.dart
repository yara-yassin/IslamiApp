import 'package:flutter/material.dart';

import '../../../../../../core/colors/islamic_app_colors.dart';
import '../../../../../../core/fonts/islami_app_fonts.dart';
import '../../../../../../core/images/images.dart';
import '../../../../../../data/suras_list.dart';
import '../../../../../../models/recent_suras_data.dart';

class RecentSurasSection extends StatelessWidget {
  final Function(int) onSuraTap;

  const RecentSurasSection({super.key, required this.onSuraTap});

  @override
  Widget build(BuildContext context) {
    if (RecentSuras.recentSura.isEmpty) {
      return const SizedBox(height: 150);
    }

    return SizedBox(
      height: 150,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: RecentSuras.recentSura.length,
        itemBuilder: (context, index) {
          final suraIndex = RecentSuras.recentSura[index];

          return GestureDetector(
            onTap: () => onSuraTap(suraIndex),
            child: Container(
              width: 283,
              margin: const EdgeInsets.only(right: 10),
              decoration: BoxDecoration(
                color: IslamicAppColors.primaryColor,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Stack(
                children: [
                  Align(
                    alignment: Alignment.bottomRight,
                    child: Image.asset(
                      AppImages.quranSuraMostRecently,
                      width: 155,
                      height: 145,
                      fit: BoxFit.contain,
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          SurasList.englishQuranSurahs[suraIndex],
                          style: IslamiAppFonts.font20W700BlackColor,
                        ),

                        const SizedBox(height: 5),

                        Text(
                          SurasList.arabicAuranSuras[suraIndex],
                          style: IslamiAppFonts.font20W700BlackColor,
                        ),

                        const Spacer(),

                        Text(
                          '${SurasList.AyaNumber[suraIndex]} Verses',
                          style: IslamiAppFonts.font14W700BlackBg,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
