import 'package:flutter/material.dart';
import 'package:islami_app/core/images/images.dart';

import '../../../../../core/shared_widgets/custom_bottom_nav_bar.dart';
import '../widgets/tabs/hadeth_tab.dart';
import '../widgets/tabs/quran_tab.dart';
import '../widgets/tabs/radio_tab.dart';
import '../widgets/tabs/sebha_tab.dart';
import '../widgets/tabs/time_tab.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;

  final List<Widget> tabsList = [
    QuranTab(),
    HadethTab(),
    SebhaTab(),
    RadioTab(),
    TimeTab(),
  ];

  final List<String> backgroundImages = [
    AppImages.quranTabBackground,
    AppImages.hadethTabBackground,
    AppImages.sebhaTabBackground,
    AppImages.radioTabBackground,
    AppImages.timeTabBackground,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: CustomBottomNavBar(
        selectedIndex: selectedIndex,
        onTap: (int index) {
          setState(() {
            selectedIndex = index;
          });
        },
      ),

      body: Stack(
        children: [
          Image.asset(
            backgroundImages[selectedIndex],
            width: double.infinity,
            height: double.infinity,
            fit: BoxFit.fill,
          ),

          SafeArea(
            child: Column(
              children: [
                Image.asset(AppImages.islamiLogo, width: 291, height: 171),

                Expanded(child: tabsList[selectedIndex]),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
