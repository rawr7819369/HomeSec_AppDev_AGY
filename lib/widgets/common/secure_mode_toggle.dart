import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_text_styles.dart';

/// Persistent secure mode toggle bar — dark navy, full-width.
/// Sits at the bottom of the home screen above the BottomNavigationBar.
class SecureModeToggle extends StatelessWidget {
  final bool isActive;
  final VoidCallback onToggle;

  const SecureModeToggle({
    super.key,
    required this.isActive,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56,
      width: double.infinity,
      color: AppColors.primaryDark,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          // Shield icon
          Icon(
            Icons.security_rounded,
            color: isActive ? AppColors.accentTeal : AppColors.textSecondary,
            size: 22,
          ),
          const SizedBox(width: 12),
          // Label
          Text(
            'SECURE MODE',
            style: AppTextStyles.labelDark.copyWith(
              fontWeight: FontWeight.w700,
              fontSize: 13,
              letterSpacing: 1.2,
            ),
          ),
          const Spacer(),
          // Cupertino Switch
          CupertinoSwitch(
            value: isActive,
            onChanged: (_) => onToggle(),
            activeTrackColor: AppColors.success,
            inactiveTrackColor: AppColors.textSecondary.withValues(alpha: 0.4),
          ),
        ],
      ),
    );
  }
}
