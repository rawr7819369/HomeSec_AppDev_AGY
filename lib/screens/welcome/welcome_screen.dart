import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_text_styles.dart';
import '../../widgets/common/homesec_logo.dart';
import '../../widgets/common/app_button.dart';
import '../../utils/router.dart';

/// Welcome screen — entry point after splash.
/// No AppBar, light background, logo + tagline + login button.
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Spacer(flex: 2),
              const HomesecLogo(size: 140, animated: false),
              const SizedBox(height: 32),
              Text(
                'WELCOME!',
                style: AppTextStyles.h1.copyWith(
                  color: AppColors.primaryDark,
                  letterSpacing: 3,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Text(
                'Your home, protected around the clock.\nFace recognition. Real-time alerts.\nComplete peace of mind.',
                style: AppTextStyles.body1.copyWith(
                  color: AppColors.textSecondary,
                ),
                textAlign: TextAlign.center,
                maxLines: 5,
              ),
              const Spacer(flex: 3),
              AppButton(
                label: 'Log In',
                variant: AppButtonVariant.primary,
                isFullWidth: true,
                onPressed: () =>
                    Navigator.pushNamed(context, AppRouter.login),
              ),
              const SizedBox(height: 12),
              AppButton(
                label: 'Create Account',
                variant: AppButtonVariant.secondary,
                isFullWidth: true,
                onPressed: () =>
                    Navigator.pushNamed(context, AppRouter.signup),
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}
