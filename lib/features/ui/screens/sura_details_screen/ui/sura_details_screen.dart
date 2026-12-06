import 'package:flutter/material.dart';
import 'package:islami_app/core/size/app_size.dart';

import '../../../../../../core/colors/islamic_app_colors.dart';
import '../../../../../../core/fonts/islami_app_fonts.dart';
import '../../../../../../core/images/images.dart';
import '../../../../../../data/suras_list.dart';

class SuraDetailsScreen extends StatelessWidget {
  const SuraDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    var height = context.height;

    // Get arguments from ModalRoute
    final arguments = ModalRoute.of(context)!.settings.arguments as Map;

    final suraIndex = arguments['suraIndex'] as int;

    final suraContent = arguments['suraContent'] as String;

    // Split Sura into Ayat
    final ayat = suraContent
        .replaceAll('\r\n', '\n')
        .split('\n')
        .map((aya) => aya.trim())
        .where((aya) => aya.isNotEmpty)
        .toList();

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,

      appBar: AppBar(
        title: Text(
          SurasList.englishQuranSurahs[suraIndex],
          style: theme.textTheme.titleLarge,
        ),
        centerTitle: true,
        backgroundColor: IslamicAppColors.transparentColor,
        iconTheme: IconThemeData(color: theme.colorScheme.primary),
      ),

      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(AppImages.suraDetailsBg),
            fit: BoxFit.fill,
          ),
        ),

        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 20,
            vertical: height * 0.025,
          ),

          child: Column(
            spacing: height * 0.06,
            children: [
              // Arabic Sura Name
              Text(
                SurasList.arabicAuranSuras[suraIndex],
                style: IslamiAppFonts.font24W700Primary,
                textAlign: TextAlign.center,
              ),

              // Sura Ayat
              Expanded(
                child: SingleChildScrollView(
                  child: Text(
                    ayat
                        .asMap()
                        .entries
                        .map((entry) {
                          return '${entry.value} ﴿${entry.key + 1}﴾';
                        })
                        .join('  '),
                    textAlign: TextAlign.center,
                    textDirection: TextDirection.rtl,
                    style: IslamiAppFonts.font20W700White.copyWith(height: 2.2),
                  ),
                ),
              ),

              SizedBox(height: height * 0.06),
            ],
          ),
        ),
      ),
    );
  }
}
