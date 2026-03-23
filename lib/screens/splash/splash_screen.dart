import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_text_styles.dart';
import '../../widgets/common/homesec_logo.dart';
import '../../utils/router.dart';

/// Splash screen — animated logo then checks auth state.
/// If logged in → home, otherwise → welcome.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 2500), () {
      if (mounted) {
        final user = FirebaseAuth.instance.currentUser;
        Navigator.pushReplacementNamed(
          context,
          user != null ? AppRouter.home : AppRouter.welcome,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const HomesecLogo(size: 120, animated: true),
            const SizedBox(height: 24),
            Text(
              'HOMESEC',
              style: AppTextStyles.h1.copyWith(
                color: AppColors.primaryDark,
                letterSpacing: 4,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Smart Security',
              style: AppTextStyles.body1.copyWith(
                color: AppColors.accentTeal,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
