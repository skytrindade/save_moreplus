import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:save_more/app/theme/app_colors.dart';
import 'package:save_more/app/theme/app_text_styles.dart';
import 'package:save_more/app/theme/app_dimensions.dart';
import 'package:save_more/app/routes/route_names.dart';

class GoalModel {
  final String id;
  final String name;
  final double targetAmount;
  final double currentAmount;
  final IconData icon;
  final Color color;

  GoalModel({
    required this.id,
    required this.name,
    required this.targetAmount,
    required this.currentAmount,
    required this.icon,
    required this.color,
  });

  double get progress => currentAmount / targetAmount;
}

class GoalsPage extends StatelessWidget {
  GoalsPage({super.key});

  // Sample goals data
  final List<GoalModel> goals = [
    GoalModel(
      id: '1',
      name: 'Travel & Vacation',
      targetAmount: 25000,
      currentAmount: 13500,
      icon: Icons.flight_takeoff,
      color: Colors.blue,
    ),
    GoalModel(
      id: '2',
      name: 'Emergency Fund',
      targetAmount: 10000,
      currentAmount: 8000,
      icon: Icons.warning,
      color: Colors.orange,
    ),
    GoalModel(
      id: '3',
      name: 'Home Purchase',
      targetAmount: 250000,
      currentAmount: 175000,
      icon: Icons.home,
      color: Colors.green,
    ),
    GoalModel(
      id: '4',
      name: 'Buying a Car',
      targetAmount: 75000,
      currentAmount: 50500,
      icon: Icons.directions_car,
      color: Colors.red,
    ),
    GoalModel(
      id: '5',
      name: 'Education',
      targetAmount: 40000,
      currentAmount: 25000,
      icon: Icons.school,
      color: Colors.purple,
    ),
    GoalModel(
      id: '6',
      name: 'Investments',
      targetAmount: 100000,
      currentAmount: 80000,
      icon: Icons.trending_up,
      color: Colors.teal,
    ),
    GoalModel(
      id: '7',
      name: 'Debt Repayment',
      targetAmount: 50000,
      currentAmount: 42000,
      icon: Icons.credit_card,
      color: Colors.indigo,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: CircleAvatar(
            backgroundImage: NetworkImage('https://via.placeholder.com/40'),
          ),
        ),
        title: Text(
          'Trezo',
          style: AppTextStyles.h1.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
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
              style: AppTextStyles.bodySmall.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Filter and sort section
          Padding(
            padding: const EdgeInsets.all(AppDimensions.paddingLg),
            child: Row(
              children: [
                Expanded(
                  child: Row(
                    children: [
                      Icon(Icons.sort, color: Colors.grey[600]),
                      const SizedBox(width: AppDimensions.spacingXs),
                      Text(
                        'Sort',
                        style: AppTextStyles.bodyMedium.copyWith(
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
                Row(
                  children: [
                    Icon(Icons.filter_list, color: Colors.grey[600]),
                    const SizedBox(width: AppDimensions.spacingXs),
                    Text(
                      'Filter',
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Goals list
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: AppDimensions.paddingLg),
              itemCount: goals.length,
              itemBuilder: (context, index) {
                final goal = goals[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: AppDimensions.spacingMd),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.1),
                        spreadRadius: 1,
                        blurRadius: 5,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(AppDimensions.paddingMd),
                    leading: CircleAvatar(
                      backgroundColor: goal.color.withOpacity(0.2),
                      child: Icon(goal.icon, color: goal.color),
                    ),
                    title: Text(
                      goal.name,
                      style: AppTextStyles.bodyMedium.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: AppDimensions.spacingXs),
                        Text(
                          '\$${goal.currentAmount.toStringAsFixed(0)}',
                          style: AppTextStyles.bodySmall.copyWith(
                            color: Colors.grey[600],
                          ),
                        ),
                        const SizedBox(height: AppDimensions.spacingXs),
                        LinearProgressIndicator(
                          value: goal.progress,
                          backgroundColor: Colors.grey[200],
                          valueColor: AlwaysStoppedAnimation<Color>(goal.color),
                        ),
                      ],
                    ),
                    trailing: Text(
                      '\$${goal.targetAmount.toStringAsFixed(0)}',
                      style: AppTextStyles.bodyMedium.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    onTap: () {
                      // Navigate to goal details
                      Get.toNamed(RouteNames.goalDetails, arguments: goal);
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Get.toNamed(RouteNames.createGoal),
        backgroundColor: AppColors.primary,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}
