import 'package:get/get.dart';
import 'package:save_more/presentation/pages/auth/gets_started_page.dart';
import 'package:save_more/presentation/pages/auth/login_page.dart';
import 'package:save_more/presentation/pages/auth/signup_page.dart';
import 'package:save_more/presentation/pages/auth/otp_verification_page.dart';
import 'package:save_more/presentation/pages/auth/reset_password_page.dart';
import 'package:save_more/presentation/pages/auth/success_page.dart';
import 'package:save_more/presentation/pages/goals/goals_onboarding_page.dart';
import 'package:save_more/presentation/pages/goals/goals_page.dart';
import 'package:save_more/presentation/pages/goals/create_goal_page.dart';
import 'package:save_more/presentation/pages/goals/add_cover_page.dart';
import 'package:save_more/presentation/models/goal.dart';
import 'package:save_more/presentation/pages/goals/goal_details_page.dart';
import 'package:save_more/presentation/pages/profile/profile_page.dart';
import 'package:save_more/presentation/pages/subscription/pro_page.dart';
import 'package:save_more/presentation/pages/goals/goals_overview_page.dart';
import 'package:save_more/presentation/pages/goals/add_savings_page.dart';
import 'package:save_more/presentation/pages/goals/withdraw_page.dart';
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
      name: RouteNames.getsStarted,
      page: () => const GetsStartedPage(),
    ),
    GetPage(
      name: RouteNames.login,
      page: () => const LoginPage(),
    ),
    GetPage(
      name: RouteNames.signup,
      page: () => const SignupPage(),
    ),
    GetPage(
      name: RouteNames.otpVerification,
      page: () => const OtpVerificationPage(),
    ),
    GetPage(
      name: RouteNames.resetPassword,
      page: () => const ResetPasswordPage(),
    ),
    GetPage(
      name: RouteNames.success,
      page: () => const SuccessPage(),
    ),
    GetPage(
      name: RouteNames.goalsOnboarding,
      page: () => const GoalsOnboardingPage(),
    ),
    GetPage(
      name: RouteNames.home,
      page: () => const HomePage(),
    ),
    GetPage(
      name: RouteNames.goals,
      page: () => GoalsPage(),
    ),
    GetPage(
      name: RouteNames.createGoal,
      page: () => const CreateGoalPage(),
    ),
    GetPage(
      name: RouteNames.addCover,
      page: () => const AddCoverPage(),
    ),
    GetPage(
      name: RouteNames.goalDetails,
      page: () => GoalDetailsPage(goal: Get.arguments as Goal),
    ),
    GetPage(
      name: RouteNames.profile,
      page: () => const ProfilePage(),
    ),
    GetPage(
      name: RouteNames.pro,
      page: () => const ProPage(),
    ),
    GetPage(
      name: RouteNames.goalsOverview,
      page: () => const GoalsOverviewPage(),
    ),
    GetPage(
      name: RouteNames.addSavings,
      page: () => const AddSavingsPage(),
    ),
    GetPage(
      name: RouteNames.withdraw,
      page: () => const WithdrawPage(),
    ),
  ];
}
