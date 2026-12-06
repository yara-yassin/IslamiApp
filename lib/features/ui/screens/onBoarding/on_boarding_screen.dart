import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';

import '../../../../core/colors/islamic_app_colors.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../data/on_boarding_data.dart';

class OnBoardingScreen extends StatelessWidget {
  const OnBoardingScreen({super.key});

  static String routeName = 'onboarding_screen';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: SafeArea(
        child: IntroductionScreen(
          globalBackgroundColor: theme.scaffoldBackgroundColor,
          pages: OnboardingData.pages,

          showBackButton: true,
          showNextButton: true,
          showDoneButton: true,
          showSkipButton: true,

          back: Text(
            'Back',
            style: theme.textTheme.titleMedium?.copyWith(
              color: IslamicAppColors.primaryColor,
            ),
          ),

          next: Text(
            'Next',
            style: theme.textTheme.titleMedium?.copyWith(
              color: IslamicAppColors.primaryColor,
            ),
          ),

          done: Text(
            'Finish',
            style: theme.textTheme.titleMedium?.copyWith(
              color: IslamicAppColors.primaryColor,
            ),
          ),

          skip: Text(
            'Skip',
            style: theme.textTheme.titleMedium?.copyWith(
              color: IslamicAppColors.primaryColor,
            ),
          ),

          onDone: () {
            Navigator.of(context).pushReplacementNamed(AppRoutes.homeRouteName);
          },

          dotsDecorator: DotsDecorator(
            activeColor: theme.colorScheme.primary,
            color: theme.colorScheme.outline,
            size: const Size(7, 7),
            activeSize: const Size(22, 7),
            spacing: const EdgeInsets.symmetric(horizontal: 4),
            activeShape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
      ),
    );
  }
}
