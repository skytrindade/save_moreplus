import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:save_more/app/theme/app_colors.dart';
import 'package:save_more/app/theme/app_text_styles.dart';
import 'package:save_more/app/theme/app_dimensions.dart';
import 'package:save_more/app/routes/route_names.dart';
import 'package:save_more/presentation/widgets/common/custom_button.dart';

class OtpVerificationPage extends StatefulWidget {
  const OtpVerificationPage({super.key});

  @override
  State<OtpVerificationPage> createState() => _OtpVerificationPageState();
}

class _OtpVerificationPageState extends State<OtpVerificationPage> {
  final List<TextEditingController> _otpControllers = List.generate(
    6,
    (index) => TextEditingController(),
  );
  final List<FocusNode> _focusNodes = List.generate(
    6,
    (index) => FocusNode(),
  );
  bool _isLoading = false;
  String _email = 'andrew.ainsley@yourdomain.com';

  @override
  void initState() {
    super.initState();
    // Get email from arguments if provided
    final args = Get.arguments;
    if (args != null && args['email'] != null) {
      _email = args['email'];
    }
  }

  @override
  void dispose() {
    for (var controller in _otpControllers) {
      controller.dispose();
    }
    for (var focusNode in _focusNodes) {
      focusNode.dispose();
    }
    super.dispose();
  }

  void _handleOtpSubmit() async {
    String otp = _otpControllers.map((controller) => controller.text).join();
    
    if (otp.length != 6) {
      Get.snackbar(
        'Invalid OTP',
        'Please enter the complete 6-digit code',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    // Simulate API call
    await Future.delayed(const Duration(seconds: 2));

    setState(() {
      _isLoading = false;
    });

    // Navigate to reset password or login
    Get.offAllNamed(RouteNames.login);
    Get.snackbar(
      'Success',
      'OTP verified successfully!',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void _handleResendOtp() {
    // Simulate resending OTP
    Get.snackbar(
      'OTP Sent',
      'A new verification code has been sent to your email',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void _onOtpChanged(String value, int index) {
    if (value.isNotEmpty) {
      if (index < 5) {
        _focusNodes[index + 1].requestFocus();
      }
    } else {
      if (index > 0) {
        _focusNodes[index - 1].requestFocus();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Get.back(),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppDimensions.paddingLg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: AppDimensions.spacingXl),
              
              // Title
              Text(
                'Forgot Password? 🔐',
                style: AppTextStyles.h1.copyWith(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              
              const SizedBox(height: AppDimensions.spacingMd),
              
              // Subtitle
              Text(
                'Enter your registered email address, and we\'ll send you a code to reset your password',
                style: AppTextStyles.bodyMedium.copyWith(
                  color: Colors.grey[600],
                ),
              ),
              
              const SizedBox(height: AppDimensions.spacingXl),
              
              // Registered email label
              Text(
                'Registered email address',
                style: AppTextStyles.bodyMedium.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              
              const SizedBox(height: AppDimensions.spacingMd),
              
              // Email display
              Container(
                padding: const EdgeInsets.all(AppDimensions.paddingMd),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
                  border: Border.all(color: Colors.grey[300]!),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.email_outlined,
                      color: Colors.grey[600],
                      size: 20,
                    ),
                    const SizedBox(width: AppDimensions.spacingMd),
                    Text(
                      _email,
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: Colors.grey[700],
                      ),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: AppDimensions.spacingXl),
              
              // OTP input fields
              Text(
                'Enter verification code',
                style: AppTextStyles.bodyMedium.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              
              const SizedBox(height: AppDimensions.spacingMd),
              
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: List.generate(
                  6,
                  (index) => _buildOtpField(index),
                ),
              ),
              
              const SizedBox(height: AppDimensions.spacingLg),
              
              // Resend code link
              Center(
                child: TextButton(
                  onPressed: _handleResendOtp,
                  child: Text(
                    'Didn\'t receive the code? Resend',
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
              
              const Spacer(),
              
              // Send OTP button
              CustomButton(
                text: 'Send OTP Code',
                onPressed: _handleOtpSubmit,
                isLoading: _isLoading,
              ),
              
              const SizedBox(height: AppDimensions.spacingLg),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOtpField(int index) {
    return Container(
      width: 50,
      height: 56,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[300]!),
        borderRadius: BorderRadius.circular(AppDimensions.radiusXs),
      ),
      child: TextField(
        controller: _otpControllers[index],
        focusNode: _focusNodes[index],
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        maxLength: 1,
        style: AppTextStyles.h3.copyWith(
          fontWeight: FontWeight.w600,
        ),
        decoration: const InputDecoration(
          counterText: '',
          border: InputBorder.none,
          contentPadding: EdgeInsets.zero,
        ),
        onChanged: (value) => _onOtpChanged(value, index),
      ),
    );
  }
}
