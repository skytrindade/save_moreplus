import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:save_more/app/theme/app_colors.dart';
import 'package:save_more/app/theme/app_text_styles.dart';
import 'package:save_more/app/theme/app_dimensions.dart';
import 'package:save_more/app/routes/route_names.dart';

class GoalsOverviewPage extends StatelessWidget {
  const GoalsOverviewPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: CircleAvatar(
            backgroundImage: NetworkImage('https://via.placeholder.com/40'),
          ),
        ),
        title: Text('Trezo', style: AppTextStyles.h1),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: AppDimensions.paddingLg),
            padding: const EdgeInsets.symmetric(
              horizontal: AppDimensions.paddingMd,
              vertical: AppDimensions.paddingXs,
            ),
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
            ),
            child: Text(
              'PRO',
              style: AppTextStyles.bodySmall.copyWith(color: Colors.white),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(AppDimensions.paddingLg),
        child: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: AppDimensions.spacingMd,
            mainAxisSpacing: AppDimensions.spacingMd,
          ),
          itemCount: 8,
          itemBuilder: (context, index) {
            return Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
              ),
              child: InkWell(
                onTap: () => Get.toNamed(RouteNames.goalDetails),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.savings, size: 50, color: AppColors.primary),
                    const SizedBox(height: AppDimensions.spacingXs),
                    Text('Goal Name', style: AppTextStyles.bodyMedium),
                    const SizedBox(height: AppDimensions.spacingXs),
                    Text('12,500', style: AppTextStyles.bodySmall),
                    Text('25,000', style: AppTextStyles.bodySmall),
                  ],
                ),
              ),
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Get.toNamed(RouteNames.createGoal),
        child: Icon(Icons.add),
      ),
    );
  }
}

