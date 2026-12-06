import 'package:flutter/material.dart';
import 'package:islami_app/core/colors/islamic_app_colors.dart';
import 'package:islami_app/core/fonts/islami_app_fonts.dart';

import '../../../../../../data/radio_data.dart';
import '../radio_tabs-widgets/radio_card.dart';

class RadioTab extends StatefulWidget {
  const RadioTab({super.key});

  @override
  State<RadioTab> createState() => _RadioTabState();
}

class _RadioTabState extends State<RadioTab> {
  bool isRadioSelected = true;

  int? playingIndex;

  final Set<int> mutedItems = {};

  List<String> get currentItems {
    return isRadioSelected ? RadioData.radios : RadioData.reciters;
  }

  void changeTab(bool radioSelected) {
    setState(() {
      isRadioSelected = radioSelected;
      playingIndex = null;
      mutedItems.clear();
    });
  }

  void togglePlay(int index) {
    setState(() {
      if (playingIndex == index) {
        playingIndex = null;
      } else {
        playingIndex = index;
      }
    });
  }

  void toggleVolume(int index) {
    setState(() {
      if (mutedItems.contains(index)) {
        mutedItems.remove(index);
      } else {
        mutedItems.add(index);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Radio & Reciters Tabs
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Container(
            decoration: BoxDecoration(
              color: IslamicAppColors.blackBgColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Expanded(
                  child: _buildTabButton(
                    title: 'Radio',
                    isSelected: isRadioSelected,
                    onTap: () => changeTab(true),
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: _buildTabButton(
                    title: 'Reciters',
                    isSelected: !isRadioSelected,
                    onTap: () => changeTab(false),
                  ),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 18),

        // Radio / Reciters List
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
            itemCount: currentItems.length,
            separatorBuilder: (context, index) {
              return const SizedBox(height: 16);
            },
            itemBuilder: (context, index) {
              return RadioCard(
                title: currentItems[index],
                isPlaying: playingIndex == index,
                isMuted: mutedItems.contains(index),
                onPlayTap: () => togglePlay(index),
                onVolumeTap: () => toggleVolume(index),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildTabButton({
    required String title,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 40,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isSelected
              ? IslamicAppColors.primaryColor
              : IslamicAppColors.transparentColor,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          title,
          style: IslamiAppFonts.font16W700White.copyWith(
            color: isSelected ? Colors.black : Colors.white,
          ),
        ),
      ),
    );
  }
}
