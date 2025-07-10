import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:save_more/app/routes/app_routes.dart';
import 'package:save_more/app/routes/route_names.dart';
import 'package:save_more/app/theme/app_theme.dart';
import 'package:save_more/presentation/pages/onboarding/onboarding_page.dart';
import 'package:save_more/presentation/pages/onboarding_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Flutter Demo',
      theme: AppTheme.lightTheme,
      initialRoute: RouteNames.splash,
      getPages: AppRoutes.routes,
     // theme: ThemeData(
       // colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
     //),
      home: const OnboardingPage(),
    );
  }
}
