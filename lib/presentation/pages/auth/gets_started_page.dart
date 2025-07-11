import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:save_more/app/theme/app_colors.dart';
import 'package:save_more/app/theme/app_text_styles.dart';
import 'package:save_more/app/theme/app_dimensions.dart';
import 'package:save_more/app/routes/route_names.dart';

class GetsStartedPage extends StatelessWidget {
  const GetsStartedPage({super.key});

  void _handleSocialLogin(String provider) {
    // Handle social login
    Get.snackbar(
      'Login',
      'Login with $provider coming soon!',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void _handleSignUp() {
    Get.toNamed(RouteNames.signup);
  }

  void _handleSignIn() {
    Get.toNamed(RouteNames.login);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppDimensions.paddingLg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: AppDimensions.spacingXl * 2),
              
              // Logo and title
              Center(
                child: Column(
                  children: [
                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Icon(
                        Icons.savings,
                        color: Colors.white,
                        size: 40,
                      ),
                    ),
                    const SizedBox(height: AppDimensions.spacingXl),
                    Text(
                      "Let's Get Started!",
                      style: AppTextStyles.h1.copyWith(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: AppDimensions.spacingMd),
                    Text(
                      "Let's dive in into your account",
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: Colors.grey[600],
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: AppDimensions.spacingXl * 2),
              
              // Social login buttons
              _buildSocialButton(
                icon: Icons.g_mobiledata,
                label: 'Continue with Google',
                onPressed: () => _handleSocialLogin('Google'),
              ),
              
              const SizedBox(height: AppDimensions.spacingMd),
              
              _buildSocialButton(
                icon: Icons.apple,
                label: 'Continue with Apple',
                onPressed: () => _handleSocialLogin('Apple'),
              ),
              
              const SizedBox(height: AppDimensions.spacingMd),
              
              _buildSocialButton(
                icon: Icons.facebook,
                label: 'Continue with Facebook',
                onPressed: () => _handleSocialLogin('Facebook'),
              ),
              
              const SizedBox(height: AppDimensions.spacingMd),
              
              _buildSocialButton(
                icon: Icons.close,
                label: 'Continue with X',
                onPressed: () => _handleSocialLogin('X'),
              ),
              
              const Spacer(),
              
              // Sign up button
              ElevatedButton(
                onPressed: _handleSignUp,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: AppDimensions.paddingMd),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
                  ),
                ),
                child: Text(
                  'Sign up',
                  style: AppTextStyles.bodySmall,
                ),
              ),
              
              const SizedBox(height: AppDimensions.spacingMd),
              
              // Sign in button
              TextButton(
                onPressed: _handleSignIn,
                style: TextButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: AppDimensions.paddingMd),
                ),
                child: Text(
                  'Sign in',
                  style: AppTextStyles.bodySmall.copyWith(
                    color: AppColors.primary,
                  ),
                ),
              ),
              
              const SizedBox(height: AppDimensions.spacingLg),
              
              // Footer links
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TextButton(
                    onPressed: () {},
                    child: Text(
                      'Privacy Policy',
                      style: AppTextStyles.bodySmall.copyWith(
                        color: Colors.grey[600],
                      ),
                    ),
                  ),
                  Text(
                    ' • ',
                    style: AppTextStyles.bodySmall.copyWith(
                      color: Colors.grey[600],
                    ),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: Text(
                      'Terms of Service',
                      style: AppTextStyles.bodySmall.copyWith(
                        color: Colors.grey[600],
                      ),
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

  Widget _buildSocialButton({
    required IconData icon,
    required String label,
    required VoidCallback onPressed,
  }) {
    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: AppDimensions.paddingMd),
        side: BorderSide(color: Colors.grey[300]!),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: AppDimensions.iconSm, color: Colors.black),
          const SizedBox(width: AppDimensions.spacingMd),
          Text(
            label,
            style: AppTextStyles.bodyMedium.copyWith(
              color: Colors.black,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
