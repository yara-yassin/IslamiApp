import 'package:flutter/material.dart';
import 'package:islami_app/core/colors/islamic_app_colors.dart';
import 'package:islami_app/core/fonts/islami_app_fonts.dart';
import 'package:islami_app/core/images/images.dart';

class RadioCard extends StatelessWidget {
  final String title;
  final bool isPlaying;
  final bool isMuted;
  final VoidCallback onPlayTap;
  final VoidCallback onVolumeTap;

  const RadioCard({
    super.key,
    required this.title,
    required this.isPlaying,
    required this.isMuted,
    required this.onPlayTap,
    required this.onVolumeTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 133,
      decoration: BoxDecoration(
        color: IslamicAppColors.primaryColor,
        borderRadius: BorderRadius.circular(20),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          // Title
          Padding(
            padding: const EdgeInsets.only(top: 15, left: 12, right: 12),
            child: Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: IslamiAppFonts.font20W700White.copyWith(
                color: IslamicAppColors.blackColor,
              ),
            ),
          ),

          // Decoration and Controls
          Expanded(
            child: Stack(
              alignment: Alignment.center,
              children: [
                Image.asset(
                  isPlaying
                      ? AppImages.soundWave
                      : AppImages.imgBottomDecoration,
                  width: double.infinity,
                  height: double.infinity,
                  color: IslamicAppColors.blackBgColor,
                  fit: BoxFit.fill,
                ),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton(
                      onPressed: onPlayTap,
                      icon: Icon(
                        isPlaying ? Icons.pause : Icons.play_arrow,
                        size: 42,
                        color: IslamicAppColors.blackColor,
                      ),
                    ),

                    const SizedBox(width: 10),

                    IconButton(
                      onPressed: onVolumeTap,
                      icon: Icon(
                        isMuted ? Icons.volume_off : Icons.volume_up,
                        size: 32,
                        color: IslamicAppColors.blackColor,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
