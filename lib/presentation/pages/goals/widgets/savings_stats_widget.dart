import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:save_more/app/theme/app_colors.dart';
import 'package:save_more/app/theme/app_text_styles.dart';

class SavingsStatsWidget extends StatelessWidget {
  final double dailySavings;
  final double weeklySavings;
  final double monthlySavings;

  const SavingsStatsWidget({
    Key? key,
    required this.dailySavings,
    required this.weeklySavings,
    required this.monthlySavings,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildSavingsStat('Daily Savings', dailySavings),
        const SizedBox(height: 24),
        _buildSavingsStat('Weekly Savings', weeklySavings),
        const SizedBox(height: 24),
        _buildSavingsStat('Monthly Savings', monthlySavings),
      ],
    );
  }

  Widget _buildSavingsStat(String title, double amount) {
    return Column(
      children: [
        Text(
          title,
          style: AppTextStyles.bodyMedium.copyWith(
            color: AppColors.onPrimary,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          NumberFormat.currency(
            locale: 'en_US',
            symbol: '\$',
            decimalDigits: 2,
          ).format(amount),
          style: AppTextStyles.bodyMedium.copyWith(
            color: AppColors.onPrimary,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}