import 'package:flutter/material.dart';

import '../../../../../../core/fonts/islami_app_fonts.dart';
import '../../../../../../core/images/images.dart';
import '../../../../../../data/suras_list.dart';

class SuraItem extends StatelessWidget {
  final int index;
  final VoidCallback onTap;

  const SuraItem({super.key, required this.index, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: SizedBox(
        height: 82,
        child: Row(
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                Image.asset(AppImages.suraNumberFrame, width: 52, height: 52),

                Text('${index + 1}', style: IslamiAppFonts.font16W700White),
              ],
            ),

            const SizedBox(width: 20),

            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    SurasList.englishQuranSurahs[index],
                    style: IslamiAppFonts.font20W700White,
                  ),

                  Text(
                    '${SurasList.AyaNumber[index]} Verses',
                    style: IslamiAppFonts.font14W700White,
                  ),
                ],
              ),
            ),

            Text(
              SurasList.arabicAuranSuras[index],
              style: IslamiAppFonts.font20W700White,
            ),
          ],
        ),
      ),
    );
  }
}
