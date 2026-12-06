import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

import '../../../../../../core/colors/islamic_app_colors.dart';
import '../../../../../../core/fonts/islami_app_fonts.dart';
import '../../../../../../data/praying_time_data.dart';
import 'prayer_header.dart';
import 'prayer_time_item.dart';

class PrayerTimesCard extends StatefulWidget {
  const PrayerTimesCard({super.key});

  @override
  State<PrayerTimesCard> createState() => _PrayerTimesCardState();
}

class _PrayerTimesCardState extends State<PrayerTimesCard> {
  int currentPrayerIndex = 2;

  @override
  Widget build(BuildContext context) {
    return PrayerHeader(
      child: Stack(
        children: [
          // Left date
          Align(
            alignment: Alignment.topLeft,
            child: Padding(
              padding: const EdgeInsets.only(left: 24, top: 14),
              child: Text(
                '16 Jul,\n2024',
                style: IslamiAppFonts.font16W700White.copyWith(height: 1.55),
              ),
            ),
          ),

          // Right date
          Align(
            alignment: Alignment.topRight,
            child: Padding(
              padding: const EdgeInsets.only(right: 24, top: 14),
              child: Text(
                '09 Muh,\n1446',
                textAlign: TextAlign.right,
                style: IslamiAppFonts.font16W700White.copyWith(height: 1.55),
              ),
            ),
          ),

          // Center title
          Align(
            alignment: Alignment.topCenter,
            child: Padding(
              padding: const EdgeInsets.only(top: 10),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Pray Time',
                    style: IslamiAppFonts.font24W700BlackBg.copyWith(
                      color: IslamicAppColors.brownColor,
                      fontSize: 22,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Tuesday',
                    style: IslamiAppFonts.font20W700BlackColor.copyWith(
                      fontSize: 22,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Prayer times carousel
          Align(
            alignment: Alignment.center,
            child: Padding(
              padding: const EdgeInsets.only(top: 55, bottom: 42),
              child: CarouselSlider.builder(
                itemCount: PrayerTimesData.prayerTimes.length,
                itemBuilder: (context, index, realIndex) {
                  final prayer = PrayerTimesData.prayerTimes[index];

                  return PrayerTimeItem(
                    name: prayer['name']!,
                    time: prayer['time']!,
                    period: prayer['period']!,
                    isSelected: currentPrayerIndex == index,
                  );
                },
                options: CarouselOptions(
                  height: 150,
                  viewportFraction: 0.29,
                  initialPage: 2,
                  enlargeCenterPage: true,
                  enlargeFactor: 0.15,
                  enableInfiniteScroll: true,
                  scrollPhysics: const BouncingScrollPhysics(),
                  onPageChanged: (index, reason) {
                    setState(() {
                      currentPrayerIndex = index;
                    });
                  },
                ),
              ),
            ),
          ),

          // Next prayer countdown
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 12, left: 18, right: 18),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Flexible(
                    child: RichText(
                      text: TextSpan(
                        style: IslamiAppFonts.font20W700BlackColor,
                        children: const [
                          TextSpan(text: 'Next Pray - '),
                          TextSpan(
                            text: '02:32',
                            style: TextStyle(fontWeight: FontWeight.w700),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(width: 12),

                  Icon(
                    Icons.volume_off_rounded,
                    color: IslamicAppColors.blackColor,
                    size: 27,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
