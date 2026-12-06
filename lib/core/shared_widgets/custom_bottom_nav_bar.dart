import 'package:flutter/material.dart';

import '../images/images.dart';

typedef OnItemTapped = Function(int);

class CustomBottomNavBar extends StatelessWidget {
  final int selectedIndex;
  final OnItemTapped onTap;

  const CustomBottomNavBar({
    super.key,
    required this.selectedIndex,
    required this.onTap,
  });

  BottomNavigationBarItem _builtBottomNavBarItem({
    required BuildContext context,
    required String icon,
    required String label,
    required int index,
  }) {
    final theme = Theme.of(context);

    return BottomNavigationBarItem(
      label: label,
      icon: selectedIndex == index
          ? Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(66),
                color: theme.scaffoldBackgroundColor,
              ),
              child: ImageIcon(AssetImage(icon)),
            )
          : ImageIcon(AssetImage(icon)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: selectedIndex,
      onTap: onTap,
      items: [
        _builtBottomNavBarItem(
          context: context,
          icon: AppImages.quranLogo,
          label: 'Quran',
          index: 0,
        ),
        _builtBottomNavBarItem(
          context: context,
          icon: AppImages.hadethLogo,
          label: 'Hadith',
          index: 1,
        ),
        _builtBottomNavBarItem(
          context: context,
          icon: AppImages.sebhaLogo,
          label: 'Sebha',
          index: 2,
        ),
        _builtBottomNavBarItem(
          context: context,
          icon: AppImages.radioLogo,
          label: 'Radio',
          index: 3,
        ),
        _builtBottomNavBarItem(
          context: context,
          icon: AppImages.timeLogo,
          label: 'Time',
          index: 4,
        ),
      ],
    );
  }
}
