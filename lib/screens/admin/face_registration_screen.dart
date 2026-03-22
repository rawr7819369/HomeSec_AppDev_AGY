import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_text_styles.dart';
import '../../utils/router.dart';
import '../../widgets/common/app_button.dart';

/// Face Registration Screen — camera capture for face registration.
/// Shows camera preview placeholder + capture button.
class FaceRegistrationScreen extends StatelessWidget {
  const FaceRegistrationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primaryDark,
        title: const Text('Face Registration'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const SizedBox(height: 20),
            // ── Instructions ─────────────────────────────
            Text(
              'Position your face in the frame',
              style: AppTextStyles.h3,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              'Make sure your face is well-lit and clearly visible.',
              style: AppTextStyles.body2.copyWith(color: AppColors.textSecondary),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),

            // ── Camera preview placeholder ───────────────
            Container(
              width: 250,
              height: 300,
              decoration: BoxDecoration(
                color: AppColors.cardDark,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColors.accentTeal, width: 2),
              ),
              child: const Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.camera_front, color: AppColors.accentTeal, size: 56),
                    SizedBox(height: 12),
                    Text(
                      'Camera Preview',
                      style: TextStyle(color: AppColors.textSecondary, fontSize: 14),
                    ),
                  ],
                ),
              ),
            ),
            const Spacer(),

            // ── Capture + Next buttons ───────────────────
            AppButton(
              label: 'Capture Face',
              onPressed: () {
                Navigator.pushNamed(context, AppRouter.faceRegistrationForm);
              },
              isFullWidth: true,
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
