import 'package:flutter/material.dart';

import '../time_tabs_widgets/azkar_section.dart';
import '../time_tabs_widgets/prayer_times_card.dart';

class TimeTab extends StatelessWidget {
  const TimeTab({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const PrayerTimesCard(),

            const SizedBox(height: 24),

            const AzkarSection(),
          ],
        ),
      ),
    );
  }
}
