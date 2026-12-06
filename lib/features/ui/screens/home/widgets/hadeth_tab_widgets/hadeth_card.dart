import 'package:flutter/material.dart';
import 'package:islami_app/core/colors/islamic_app_colors.dart';

import '../../../../../../core/fonts/islami_app_fonts.dart';
import '../../../../../../core/images/images.dart';

class HadethCard extends StatelessWidget {
  final String hadethContent;

  const HadethCard({super.key, required this.hadethContent});

  @override
  Widget build(BuildContext context) {
    final lines = hadethContent
        .replaceAll('\r\n', '\n')
        .split('\n')
        .map((line) => line.trim())
        .where((line) => line.isNotEmpty)
        .toList();

    final hadethTitle = lines.isNotEmpty ? lines.first : '';

    final hadethText = lines.length > 1 ? lines.skip(1).join('\n') : '';

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          color: IslamicAppColors.primaryColor,
          image: DecorationImage(
            image: AssetImage(AppImages.hadethDetailsBg),
            fit: BoxFit.fill,
          ),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 30),
        child: Column(
          children: [
            Text(
              hadethTitle,
              textAlign: TextAlign.center,
              style: IslamiAppFonts.font20W700BlackColor,
            ),
            const SizedBox(height: 20),
            Expanded(
              child: SingleChildScrollView(
                child: Text(
                  hadethText,
                  textAlign: TextAlign.center,
                  textDirection: TextDirection.rtl,
                  style: IslamiAppFonts.font14W700BlackColor.copyWith(
                    height: 2,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
