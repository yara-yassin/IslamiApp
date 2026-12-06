import 'package:flutter/material.dart';
import 'package:islami_app/core/routes/app_routes.dart';

import 'core/theming/app_theme.dart';
import 'features/ui/screens/home/ui/home_screen.dart';
import 'features/ui/screens/onBoarding/on_boarding_screen.dart';
import 'features/ui/screens/sura_details_screen/ui/sura_details_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.onBoardingRouteName,
      routes: {
        AppRoutes.onBoardingRouteName: (context) => OnBoardingScreen(),
        AppRoutes.homeRouteName: (context) => HomeScreen(),

        // AppRoutes.suraDetailsRouteName: (context) => const SuraDetailsScreen(),
      },
      onGenerateRoute: (settings) {
        if (settings.name == AppRoutes.suraDetailsRouteName) {
          return PageRouteBuilder(
            settings: settings,
            transitionDuration: Duration.zero,
            reverseTransitionDuration: Duration.zero,
            pageBuilder: (context, animation, secondaryAnimation) {
              return const SuraDetailsScreen();
            },
          );
        }

        return null;
      },
      theme: AppTheme.darkTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.dark,
    );
  }
}
