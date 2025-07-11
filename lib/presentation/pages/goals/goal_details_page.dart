import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:save_more/app/theme/app_colors.dart';
import 'package:save_more/app/theme/app_text_styles.dart';
import 'package:save_more/app/theme/app_dimensions.dart';
import 'package:save_more/app/routes/route_names.dart';
import 'package:save_more/presentation/models/goal.dart';
import 'package:save_more/presentation/widgets/common/custom_button.dart';
import 'package:save_more/presentation/widgets/common/custom_text_field.dart';

class GoalDetailsPage extends StatelessWidget {
  final Goal goal;

  const GoalDetailsPage({super.key, required this.goal});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.black),
          onPressed: () => Get.back(),
        ),
        title: Text(
          'Create New Goal',
          style: AppTextStyles.h2.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppDimensions.paddingLg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Cover and change button
              Center(
                child: GestureDetector(
                  onTap: () => Get.toNamed(RouteNames.addCover),
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: 40,
                        backgroundColor: AppColors.primary,
                        child: const Icon(Icons.photo, color: Colors.white),
                      ),
                      const SizedBox(height: AppDimensions.spacingMd),
                      const Text(
                        'Change Cover',
                        style: TextStyle(
                          color: AppColors.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: AppDimensions.spacingLg),

              // Goal name
              Text(
                'Goal Name',
                style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: AppDimensions.spacingXs),
              CustomTextField(
                hintText: 'Travel & Vacation',
              ),

              const SizedBox(height: AppDimensions.spacingMd),

              // Goal amount
              Text(
                'Goal Amount',
                style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: AppDimensions.spacingXs),
              CustomTextField(
                hintText: '25,000',
              ),

              const SizedBox(height: AppDimensions.spacingMd),

              // Currency
              Text(
                'Currency',
                style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: AppDimensions.spacingXs),
              CustomTextField(
                hintText: '24 USD',
              ),

              const SizedBox(height: AppDimensions.spacingMd),

              // Deadline
              Text(
                'Deadline (Optional)',
                style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: AppDimensions.spacingXs),
              CustomTextField(
                hintText: 'Thursday, 26 Dec, 2024',
                readOnly: true,
                suffixIcon: const Icon(Icons.calendar_today_outlined),
                onTap: () {}, // Implement date picker
              ),

              const SizedBox(height: AppDimensions.spacingMd),

              // Note
              Text(
                'Note (Optional)',
                style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: AppDimensions.spacingXs),
              CustomTextField(
                hintText: 'Enter any additional notes',
              ),

              const Spacer(),

              // Action buttons
              Row(
                children: [
                  Expanded(
                    child: CustomButton(
                      text: 'Cancel',
                      onPressed: () => Get.back(),
                    ),
                  ),
                  const SizedBox(width: AppDimensions.spacingMd),
                  Expanded(
                    child: CustomButton(
                      text: 'Save',
                      onPressed: () {}, // Implement save functionality
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

