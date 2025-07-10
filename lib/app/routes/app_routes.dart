import 'package:get/get.dart';
import 'package:save_more/presentation/pages/auth/login_page.dart';
import 'package:save_more/presentation/pages/home/home_page.dart';
import 'package:save_more/presentation/pages/onboarding/onboarding_page.dart';
import 'package:save_more/presentation/pages/splash/splash_page.dart';

import 'route_names.dart';

class AppRoutes {
  static final routes = [
    GetPage(
      name: RouteNames.splash,
      page: () => const SplashPage(),
    ),
    GetPage(
      name: RouteNames.onboarding,
      page: () => const OnboardingPage(),
    ),
    GetPage(
      name: RouteNames.login,
      page: () => const LoginPage(),
    ),
      GetPage(
      name: RouteNames.home,
      page: () => const HomePage(),
    ),
    /*
    GetPage(
      name: RouteNames.signup,
      page: () => const SignupPage(),
    ),
    GetPage(
      name: RouteNames.forgotPassword,
      page: () => const ForgotPasswordPage(),
    ),
    GetPage(
      name: RouteNames.otpVerification,
      page: () => const OtpVerificationPage(),
    ),
    GetPage(
      name: RouteNames.home,
      page: () => const HomePage(),
    ),
    GetPage(
      name: RouteNames.goals,
      page: () => const GoalsPage(),
    ),
    GetPage(
      name: RouteNames.createGoal,
      page: () => const CreateGoalPage(),
    ),
    GetPage(
      name: RouteNames.profile,
      page: () => const ProfilePage(),
    ), */
  ];
}
