import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:islami_app/core/fonts/islami_app_fonts.dart';

import '../core/colors/islamic_app_colors.dart';
import '../core/images/images.dart';

class OnboardingData {
  static PageDecoration pageDecoration = PageDecoration(
    pageColor: IslamicAppColors.blackBgColor,

    imageFlex: 10,
    bodyFlex: 3,

    imagePadding: EdgeInsets.zero,

    bodyPadding: const EdgeInsets.only(top: 10, left: 24, right: 24),

    titlePadding: EdgeInsets.zero,

    bodyAlignment: Alignment.topCenter,

    titleTextStyle: IslamiAppFonts.font24W700Primary,

    bodyTextStyle: IslamiAppFonts.font20W700Primary.copyWith(
      height: 1.3,
      fontSize: 18,
    ),
  );

  static final List<PageViewModel> pages = [
    PageViewModel(
      title: 'Welcome To Islami App',
      body: '',
      image: Column(
        children: [
          Image.asset(
            AppImages.islamiLogo,
            width: 291,
            height: 171,
            fit: BoxFit.contain,
          ),

          Expanded(
            child: Center(
              child: Image.asset(AppImages.onboarding_1, fit: BoxFit.contain),
            ),
          ),
        ],
      ),
      decoration: pageDecoration,
    ),

    PageViewModel(
      title: 'Welcome To Islami',
      body: 'We Are Very Excited To Have You In Our Community',
      image: Column(
        children: [
          Image.asset(
            AppImages.islamiLogo,
            width: 291,
            height: 171,
            fit: BoxFit.contain,
          ),
          Expanded(
            child: Image.asset(AppImages.onboarding_2, fit: BoxFit.contain),
          ),
        ],
      ),
      decoration: pageDecoration,
    ),

    PageViewModel(
      title: 'Reading the Quran',
      body: 'Read, and your Lord is the Most Generous',
      image: Column(
        children: [
          Image.asset(
            AppImages.islamiLogo,
            width: 291,
            height: 171,
            fit: BoxFit.contain,
          ),
          Expanded(
            child: Image.asset(AppImages.onboarding_3, fit: BoxFit.contain),
          ),
        ],
      ),
      decoration: pageDecoration,
    ),

    PageViewModel(
      title: 'Tasbeeh',
      body: 'Praise the name of your Lord, the Most High',
      image: Column(
        children: [
          Image.asset(
            AppImages.islamiLogo,
            width: 291,
            height: 171,
            fit: BoxFit.contain,
          ),
          Expanded(
            child: Image.asset(AppImages.onboarding_4, fit: BoxFit.contain),
          ),
        ],
      ),
      decoration: pageDecoration,
    ),

    PageViewModel(
      title: 'Holy Quran Radio',
      body: 'You can listen to the Holy Quran Radio through the application for free and easily',
      image: Column(
        children: [
          Image.asset(
            AppImages.islamiLogo,
            width: 291,
            height: 171,
            fit: BoxFit.contain,
          ),
          Expanded(
            child: Image.asset(AppImages.onboarding_5, fit: BoxFit.contain),
          ),
        ],
      ),
      decoration: pageDecoration,
    ),
  ];
}
