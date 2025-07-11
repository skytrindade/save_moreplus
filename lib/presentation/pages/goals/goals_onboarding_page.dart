import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:save_more/app/theme/app_colors.dart';
import 'package:save_more/app/theme/app_text_styles.dart';
import 'package:save_more/app/theme/app_dimensions.dart';
import 'package:save_more/app/routes/route_names.dart';
import 'package:save_more/presentation/widgets/common/custom_button.dart';

class GoalsOnboardingPage extends StatelessWidget {
  const GoalsOnboardingPage({super.key});

  void _handleCreateGoal() {
    // Navigate to the create goal page
    Get.toNamed(RouteNames.createGoal);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text('Trezo', style: AppTextStyles.h1),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: AppDimensions.paddingLg),
            child: TextButton(
              onPressed: () {},
              child: Text('PRO', style: AppTextStyles.bodyMedium.copyWith(color: AppColors.primary)),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppDimensions.paddingLg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: AppDimensions.spacingXl),
              
              // Onboarding illustration
              Center(
                child: Icon(
                  Icons.savings,
                  size: 100,
                  color: AppColors.primary,
                ),
              ),
              
              const SizedBox(height: AppDimensions.spacingXl * 2),
              
              // Title
              Text(
                'Ready to start saving?',
                style: AppTextStyles.h1.copyWith(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              
              const SizedBox(height: AppDimensions.spacingMd),
              
              // Subtitle
              Text(
                'You haven\'t set any savings goals yet.',
                style: AppTextStyles.bodyMedium.copyWith(
                  color: Colors.grey[600],
                ),
                textAlign: TextAlign.center,
              ),
              
              const Spacer(),
              
              // Create first goal button
              CustomButton(
                text: 'Create Your First Goal',
                onPressed: _handleCreateGoal,
                icon: Icon(Icons.add),
              ),
              
              const SizedBox(height: AppDimensions.spacingLg),
            ],
          ),
        ),
      ),
    );
  }
}
