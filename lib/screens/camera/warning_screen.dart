import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_text_styles.dart';
import '../../widgets/common/app_button.dart';

/// Warning Screen — displayed when an unknown face is detected.
/// Red-themed alert with face icon, timestamp, and action buttons.
class WarningScreen extends StatelessWidget {
  const WarningScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primaryDark,
        title: const Text('Security Alert'),
        centerTitle: true,
        elevation: 0,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // ── Alert Icon ──────────────────────────────
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color: AppColors.danger.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.warning_amber_rounded,
                  color: AppColors.danger,
                  size: 56,
                ),
              ),
              const SizedBox(height: 24),

              // ── Title ───────────────────────────────────
              Text(
                'Unknown Face Detected!',
                style: AppTextStyles.h2.copyWith(
                  color: AppColors.danger,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),

              // ── Description ─────────────────────────────
              Text(
                'An unregistered person has been detected on the camera at 10:43 PM.',
                style: AppTextStyles.body1.copyWith(
                  color: AppColors.textSecondary,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                'Secure mode has been activated.',
                style: AppTextStyles.body2.copyWith(
                  color: AppColors.danger,
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),

              // ── Snapshot preview ─────────────────────────
              Container(
                width: double.infinity,
                height: 180,
                decoration: BoxDecoration(
                  color: AppColors.cardDark,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.danger, width: 2),
                ),
                child: const Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.face_retouching_off,
                        color: AppColors.danger,
                        size: 48,
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Snapshot captured',
                        style: TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 32),

              // ── Action buttons ──────────────────────────
              AppButton(
                label: 'Trigger Alarm',
                onPressed: () {
                  // TODO: trigger alarm via Firebase in Track B
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Alarm triggered! (mock)'),
                      backgroundColor: AppColors.danger,
                    ),
                  );
                },
                variant: AppButtonVariant.danger,
                isFullWidth: true,
              ),
              const SizedBox(height: 12),
              AppButton(
                label: 'Dismiss',
                onPressed: () => Navigator.pop(context),
                variant: AppButtonVariant.secondary,
                isFullWidth: true,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
