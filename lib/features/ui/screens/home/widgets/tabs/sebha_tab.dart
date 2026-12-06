import 'package:flutter/material.dart';
import 'package:islami_app/core/fonts/islami_app_fonts.dart';

import '../../../../../../core/images/images.dart';
import '../../../../../../data/sebha_data.dart';

class SebhaTab extends StatefulWidget {
  const SebhaTab({super.key});

  @override
  State<SebhaTab> createState() => _SebhaTabState();
}

class _SebhaTabState extends State<SebhaTab> {
  final List<String> azkar = SebhaData.azkar;

  int zekrIndex = 0;
  int counter = 0;

  double rotationTurns = 0;

  static const int targetCount = 33;

  void onSebhaTap() {
    setState(() {
      rotationTurns += 1 / targetCount;

      counter++;

      if (counter == targetCount) {
        counter = 0;
        zekrIndex = (zekrIndex + 1) % azkar.length;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 12),

        Text(
          'سَبِّحِ اسْمَ رَبِّكَ الْأَعْلَى',
          style: IslamiAppFonts.font20W700White.copyWith(fontSize: 24),
          textAlign: TextAlign.center,
        ),

        const SizedBox(height: 35),

        Expanded(
          child: Center(
            child: GestureDetector(
              onTap: onSebhaTap,
              child: Stack(
                alignment: Alignment.center,
                clipBehavior: Clip.none,
                children: [
                  // Rotating Sebha
                  AnimatedRotation(
                    turns: rotationTurns,
                    duration: const Duration(milliseconds: 250),
                    curve: Curves.easeInOut,
                    child: Image.asset(
                      AppImages.sebhaImg,
                      // width: circleSize,
                      // height: circleSize,
                      fit: BoxFit.contain,
                    ),
                  ),

                  // Zekr and Counter
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Center(
                        child: SingleChildScrollView(
                          physics: const BouncingScrollPhysics(),
                          child: Text(
                            azkar[zekrIndex],
                            textAlign: TextAlign.center,
                            textDirection: TextDirection.rtl,
                            style: IslamiAppFonts.font20W700White.copyWith(
                              fontSize: 24,
                              // height: 1.6,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 15),

                      Text('$counter', style: IslamiAppFonts.font36W700White),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),

        const SizedBox(height: 20),
      ],
    );
  }
}
