// lib/presentation/widgets/common/error_widget.dart
import 'package:flutter/material.dart';
import 'package:save_more/app/theme/app_colors.dart';
import 'package:save_more/app/theme/app_text_styles.dart';
import 'package:save_more/app/theme/app_dimensions.dart';
import 'package:save_more/presentation/widgets/common/custom_button.dart';

class CustomErrorWidget extends StatelessWidget {
  final String message;
  final String? buttonText;
  final VoidCallback? onRetry;
  final IconData? icon;
  final bool showIcon;
  final EdgeInsetsGeometry? padding;

  const CustomErrorWidget({
    super.key,
    required this.message,
    this.buttonText,
    this.onRetry,
    this.icon,
    this.showIcon = true,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: padding ?? const EdgeInsets.all(AppDimensions.paddingMd),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (showIcon) ...[
              Icon(
                icon ?? Icons.error_outline,
                size: 64,
                color: AppColors.error,
              ),
              const SizedBox(height: AppDimensions.spacingMd),
            ],
            Text(
              message,
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
            if (buttonText != null && onRetry != null) ...[
              const SizedBox(height: AppDimensions.spacingLg),
              CustomButton(
                text: buttonText!,
                onPressed: onRetry,
                type: ButtonType.outline,
                width: 200,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// Specialized error widgets for common scenarios
class NetworkErrorWidget extends StatelessWidget {
  final VoidCallback? onRetry;

  const NetworkErrorWidget({
    super.key,
    this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return CustomErrorWidget(
      message: 'No internet connection.\nPlease check your network settings.',
      buttonText: 'Try Again',
      onRetry: onRetry,
      icon: Icons.wifi_off,
    );
  }
}

class ServerErrorWidget extends StatelessWidget {
  final VoidCallback? onRetry;

  const ServerErrorWidget({
    super.key,
    this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return CustomErrorWidget(
      message: 'Something went wrong on our end.\nPlease try again later.',
      buttonText: 'Retry',
      onRetry: onRetry,
      icon: Icons.cloud_off,
    );
  }
}

class EmptyStateWidget extends StatelessWidget {
  final String title;
  final String? subtitle;
  final String? buttonText;
  final VoidCallback? onButtonPressed;
  final IconData? icon;

  const EmptyStateWidget({
    super.key,
    required this.title,
    this.subtitle,
    this.buttonText,
    this.onButtonPressed,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppDimensions.paddingMd),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon ?? Icons.inbox_outlined,
              size: 64,
              color: AppColors.onSurfaceVariant,
            ),
            const SizedBox(height: AppDimensions.spacingMd),
            Text(
              title,
              style: AppTextStyles.h4.copyWith(
                color: AppColors.onSurface,
              ),
              textAlign: TextAlign.center,
            ),
            if (subtitle != null) ...[
              const SizedBox(height: AppDimensions.spacingSm),
              Text(
                subtitle!,
                style: AppTextStyles.bodyMedium.copyWith(
                  color: AppColors.onSurfaceVariant,
                ),
                textAlign: TextAlign.center,
              ),
            ],
            if (buttonText != null && onButtonPressed != null) ...[
              const SizedBox(height: AppDimensions.spacingLg),
              CustomButton(
                text: buttonText!,
                onPressed: onButtonPressed,
                type: ButtonType.primary,
                width: 200,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// Specific empty states for the app
class NoGoalsWidget extends StatelessWidget {
  final VoidCallback? onCreateGoal;

  const NoGoalsWidget({
    super.key,
    this.onCreateGoal,
  });

  @override
  Widget build(BuildContext context) {
    return EmptyStateWidget(
      title: 'No Goals Yet',
      subtitle: 'Create your first financial goal\nto start tracking your progress.',
      buttonText: 'Create Goal',
      onButtonPressed: onCreateGoal,
      icon: Icons.flag_outlined,
    );
  }
}

class NoTransactionsWidget extends StatelessWidget {
  final VoidCallback? onAddTransaction;

  const NoTransactionsWidget({
    super.key,
    this.onAddTransaction,
  });

  @override
  Widget build(BuildContext context) {
    return EmptyStateWidget(
      title: 'No Transactions',
      subtitle: 'Add your first transaction\nto start tracking your expenses.',
      buttonText: 'Add Transaction',
      onButtonPressed: onAddTransaction,
      icon: Icons.receipt_long_outlined,
    );
  }
}

// Error banner for showing inline errors
class ErrorBanner extends StatelessWidget {
  final String message;
  final VoidCallback? onDismiss;
  final Color? backgroundColor;
  final Color? textColor;

  const ErrorBanner({
    super.key,
    required this.message,
    this.onDismiss,
    this.backgroundColor,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppDimensions.paddingMd),
      decoration: BoxDecoration(
        color: backgroundColor ?? AppColors.error.withOpacity(0.1),
        borderRadius: BorderRadius.circular(AppDimensions.radiusSm),
        border: Border.all(
          color: AppColors.error.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Icon(
            Icons.error_outline,
            color: textColor ?? AppColors.error,
            size: AppDimensions.iconSm,
          ),
          const SizedBox(width: AppDimensions.spacingSm),
          Expanded(
            child: Text(
              message,
              style: AppTextStyles.bodySmall.copyWith(
                color: textColor ?? AppColors.error,
              ),
            ),
          ),
          if (onDismiss != null) ...[
            const SizedBox(width: AppDimensions.spacingSm),
            GestureDetector(
              onTap: onDismiss,
              child: Icon(
                Icons.close,
                color: textColor ?? AppColors.error,
                size: AppDimensions.iconSm,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

// Success banner for showing success messages
class SuccessBanner extends StatelessWidget {
  final String message;
  final VoidCallback? onDismiss;

  const SuccessBanner({
    super.key,
    required this.message,
    this.onDismiss,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppDimensions.paddingMd),
      decoration: BoxDecoration(
        color: AppColors.success.withOpacity(0.1),
        borderRadius: BorderRadius.circular(AppDimensions.radiusSm),
        border: Border.all(
          color: AppColors.success.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Icon(
            Icons.check_circle_outline,
            color: AppColors.success,
            size: AppDimensions.iconSm,
          ),
          const SizedBox(width: AppDimensions.spacingSm),
          Expanded(
            child: Text(
              message,
              style: AppTextStyles.bodySmall.copyWith(
                color: AppColors.success,
              ),
            ),
          ),
          if (onDismiss != null) ...[
            const SizedBox(width: AppDimensions.spacingSm),
            GestureDetector(
              onTap: onDismiss,
              child: Icon(
                Icons.close,
                color: AppColors.success,
                size: AppDimensions.iconSm,
              ),
            ),
          ],
        ],
      ),
    );
  }
}