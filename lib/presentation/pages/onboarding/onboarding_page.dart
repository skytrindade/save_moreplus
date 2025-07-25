import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:save_more/app/routes/route_names.dart';
import 'package:save_more/app/theme/app_colors.dart';
import 'package:save_more/app/theme/app_dimensions.dart';
import 'package:save_more/app/theme/app_images.dart';
import 'package:save_more/app/theme/app_text_styles.dart';
import 'package:save_more/presentation/models/onboarding_item.dart';
import 'package:save_more/presentation/widgets/common/custom_button.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  late PageController _pageController;
  int _currentPage = 0;

  final List<OnboardingItem> _items = [
    OnboardingItem(
      title: 'Set Your Goals',
      description:
          'Set savings goals, record your progress, and achieve your dreams faster.',
      icon: AppImages.fig_goals,
    ),
    OnboardingItem(
      title: 'Track & Achieve',
      description:
          'Easily monitor goals, record income and expenses, and witness your progress.',
      icon: AppImages.fig_calender,
    ),
    OnboardingItem(
      title: 'Unlock Premium',
      description:
          'Upgrade to Premium for advanced features to get more benefits.',
      icon: AppImages.fig_save,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _nextPage() {
    if (_currentPage < _items.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      Get.offAllNamed(RouteNames.otpVerification);
    }
  }

  void _skipOnboarding() {
    Get.offAllNamed(RouteNames.login);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Skip button
            Padding(
              padding: const EdgeInsets.all(AppDimensions.paddingMd),
              child: Align(
                alignment: Alignment.topRight,
                child: TextButton(
                  onPressed: _skipOnboarding,
                  child: Text(
                    'Skip',
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: AppColors.onSurfaceVariant,
                    ),
                  ),
                ),
              ),
            ),

            // Page content
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                },
                itemCount: _items.length,
                itemBuilder: (context, index) {
                  return _buildOnboardingItem(_items[index]);
                },
              ),
            ),

            // Page indicators
            _buildPageIndicators(),

            // Navigation buttons
            Padding(
              padding: const EdgeInsets.all(AppDimensions.paddingMd),
              child: CustomButton(
                text:
                    _currentPage == _items.length - 1
                        ? 'Get Started'
                        : 'Continue',
                onPressed: _nextPage,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOnboardingItem(OnboardingItem item) {
    return Padding(
      padding: const EdgeInsets.all(AppDimensions.paddingMd),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Icon
          Container(
            width: 300,
            height: 300,
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(AppDimensions.radiusXl),
            ),
            child: SvgPicture.asset(item.icon),
          ),

          const SizedBox(height: AppDimensions.spacingXl),

          // Title
          Text(
            item.title,
            style: AppTextStyles.h2,
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: AppDimensions.spacingMd),

          // Description
          Text(
            item.description,
            style: AppTextStyles.bodyLarge.copyWith(
              color: AppColors.onSurfaceVariant,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildPageIndicators() {
    return Padding(
      padding: const EdgeInsets.all(AppDimensions.paddingMd),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(
          _items.length,
          (index) =>
              Container(
                margin: const EdgeInsets.symmetric(
                  horizontal: AppDimensions.spacingXs,
                ),
                width: _currentPage == index ? 24 : 8,
                height: 8,
                decoration: BoxDecoration(
                  color:
                      _currentPage == index
                          ? AppColors.primary
                          : AppColors.onSurfaceVariant,
                  borderRadius: BorderRadius.circular(
                    AppDimensions.radiusRound,
                  ),
                ),
              ),
        ),
      ),
    );
  }
}
