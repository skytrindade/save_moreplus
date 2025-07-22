import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:save_more/app/theme/app_colors.dart';
import 'package:save_more/app/theme/app_text_styles.dart';
import 'package:save_more/data/models/transaction_model.dart';
import 'package:save_more/data/models/goal_model.dart';
import 'package:save_more/presentation/controllers/goal_controller.dart';
import 'package:save_more/presentation/pages/goals/widgets/progress_circle_widget.dart';
import 'package:save_more/presentation/pages/goals/widgets/savings_stats_widget.dart';
import 'package:save_more/presentation/widgets/common/custom_app_bar.dart';
import 'package:save_more/presentation/widgets/common/custom_loading_btn.dart';

class GoalDetailsPage extends GetView<GoalController> {
  const GoalDetailsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final String goalId = Get.arguments as String;
    
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomAppBar(
        title: 'Travel & Vacation',
        showBackButton: true,
        actions: [
          IconButton(
            onPressed: () => _showOptionsMenu(context),
            icon: Icon(Icons.more_vert, color: AppColors.onBackground),
          ),
        ],
      ),
      body: Obx(() {
        final goal = controller.getGoalByIdReactive(goalId);
        
        if (goal == null) {
          return Center(
            child: Text(
              'Goal not found',
              style: AppTextStyles.bodyMedium,
            ),
          );
        }

        return SingleChildScrollView(
          padding: EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTabSelector(),
              SizedBox(height: 32),
              _buildProgressSection(goal as GoalModel),
              SizedBox(height: 32),
              _buildSavingsAmounts(goal as GoalModel),
              SizedBox(height: 24),
              _buildSavingsStats(),
              SizedBox(height: 16),
              _buildNotesSection(goal as GoalModel),
              SizedBox(height: 32),
              _buildActionButtons(goal as GoalModel),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildTabSelector() {
    return Container(
      height: 48,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: Container(
              margin: EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child: Text(
                  'Goal',
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: Center(
              child: Text(
                'Records',
                style: AppTextStyles.bodyMedium.copyWith(
                  color: AppColors.onPrimary,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProgressSection(GoalModel goal) {
    return Container(
      padding: EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          ProgressCircleWidget(
            progress: goal.progressPercentage,
            size: 180,
            strokeWidth: 12,
            backgroundColor: AppColors.surface,
            progressColor: AppColors.primary,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundImage: AssetImage('assets/images/vacation_family.jpg'),
                ),
                SizedBox(height: 12),
                Text(
                  goal.progressPercentageText,
                  style: AppTextStyles.bodyLarge.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppColors.onSurface,
                  ),
                ),
              ],
            ),  
          ),
        ],
      ),
    );
  }

  Widget _buildSavingsAmounts(GoalModel goal) {
    final formatter = NumberFormat.currency(symbol: '\$', decimalDigits: 0);
    
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Savings',
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.onPrimary,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildAmountColumn(
                label: 'Saved',
                amount: formatter.format(goal.currentAmount),
                color: AppColors.success,
              ),
              _buildAmountColumn(
                label: 'Remaining',
                amount: formatter.format(goal.remainingAmount),
                color: AppColors.warning,
              ),
              _buildAmountColumn(
                label: 'Goal',
                amount: formatter.format(goal.targetAmount),
                color: AppColors.primary,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAmountColumn({
    required String label,
    required String amount,
    required Color color,
  }) {
    return Column(
      children: [
        Text(
          amount,
          style: AppTextStyles.buttonMedium.copyWith(
            fontWeight: FontWeight.bold,
            color: AppColors.onSurface,
          ),
        ),
        SizedBox(height: 4),
        Text(
          label,
          style: AppTextStyles.caption.copyWith(
            color: AppColors.onPrimary,
          ),
        ),
      ],
    );
  }

  Widget _buildSavingsStats() {
    return Obx(() {
      final stats = controller;
      
      return SavingsStatsWidget(
        dailySavings: stats?.dailySavings.value ?? 0,
        weeklySavings: stats?.weeklySavings.value ?? 0,
        monthlySavings: stats?.monthlySavings.value ?? 0,
      );
    });
  }

  Widget _buildNotesSection(GoalModel goal) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Note',
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.onPrimary,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 8),
          Text(
            goal.description ?? 'Vacation with family',
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.onSurface,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons(GoalModel goal) {
    return Row(
      children: [
        Expanded(
          child: CustomButtonV2(
            text: 'Withdraw',
            onPressed: () => _showWithdrawDialog(goal),
            backgroundColor: Colors.white,
            textColor: AppColors.primary,
            borderColor: AppColors.primary,
          ),
        ),
        SizedBox(width: 16),
        Expanded(
          child: CustomButtonV2(
            text: 'Add Savings',
            onPressed: () => _showAddSavingsDialog(goal),
            backgroundColor: AppColors.primary,
          ),
        ),
      ],
    );
  }

  void _showOptionsMenu(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: Icon(Icons.edit),
              title: Text('Edit Goal'),
              onTap: () {
                Navigator.pop(context);
                Get.toNamed('/edit-goal');
              },
            ),
            ListTile(
              leading: Icon(Icons.pause),
              title: Text('Pause Goal'),
              onTap: () {
                Navigator.pop(context);
                controller.toggleGoalStatus(Get.arguments as String);
              },
            ),
            ListTile(
              leading: Icon(Icons.delete, color: AppColors.error),
              title: Text('Delete Goal', style: TextStyle(color: AppColors.error)),
              onTap: () {
                Navigator.pop(context);
                _showDeleteConfirmation();
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showAddSavingsDialog(GoalModel goal) {
    Get.dialog(
      AlertDialog(
        title: Text('Add Savings'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              decoration: InputDecoration(
                labelText: 'Amount',
                prefixText: '\$',
              ),
              keyboardType: TextInputType.number,
              onSubmitted: (value) {
                final amount = double.tryParse(value);
                if (amount != null && amount > 0) {
                  controller.addTransaction(goal.id, amount, TransactionType.deposit);
                  Get.back();
                }
              },
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              // Handle add savings
              Get.back();
            },
            child: Text('Add'),
          ),
        ],
      ),
    );
  }

  void _showWithdrawDialog(GoalModel goal) {
    Get.dialog(
      AlertDialog(
        title: Text('Withdraw'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              decoration: InputDecoration(
                labelText: 'Amount',
                prefixText: '\$',
              ),
              keyboardType: TextInputType.number,
              onSubmitted: (value) {
                final amount = double.tryParse(value);
                if (amount != null && amount > 0 && amount <= goal.currentAmount) {
                  controller.addTransaction(goal.id, amount, TransactionType.withdrawal);
                  Get.back();
                }
              },
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              // Handle withdrawal
              Get.back();
            },
            child: Text('Withdraw'),
          ),
        ],
      ),
    );
  }

  void _showDeleteConfirmation() {
    Get.dialog(
      AlertDialog(
        title: Text('Delete Goal'),
        content: Text('Are you sure you want to delete this goal? This action cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              controller.deleteGoal(Get.arguments as String);
              Get.back();
              Get.back(); // Return to previous screen
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.error,
            ),
            child: Text('Delete'),
          ),
        ],
      ),
    );
  }
}