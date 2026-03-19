import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_text_styles.dart';

/// Button variant enum for AppButton.
enum AppButtonVariant { primary, secondary, danger, success }

/// HomeSec reusable button component.
/// Handles loading state, disabled state, and full-width layout.
class AppButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final AppButtonVariant variant;
  final bool isLoading;
  final bool isFullWidth;
  final double? width;

  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = AppButtonVariant.primary,
    this.isLoading = false,
    this.isFullWidth = false,
    this.width,
  });

  Color get _bgColor {
    return switch (variant) {
      AppButtonVariant.primary => AppColors.primaryDark,
      AppButtonVariant.secondary => Colors.transparent,
      AppButtonVariant.danger => AppColors.danger,
      AppButtonVariant.success => AppColors.success,
    };
  }

  Color get _fgColor {
    return switch (variant) {
      AppButtonVariant.secondary => AppColors.primaryDark,
      _ => AppColors.textOnDark,
    };
  }

  BorderSide get _borderSide {
    if (variant == AppButtonVariant.secondary) {
      return const BorderSide(color: AppColors.primaryDark, width: 1.5);
    }
    return BorderSide.none;
  }

  @override
  Widget build(BuildContext context) {
    final isDisabled = onPressed == null || isLoading;

    Widget buttonChild = isLoading
        ? SizedBox(
            height: 22,
            width: 22,
            child: CircularProgressIndicator.adaptive(
              valueColor: AlwaysStoppedAnimation<Color>(_fgColor),
              strokeWidth: 2.5,
            ),
          )
        : Text(label, style: AppTextStyles.button.copyWith(color: _fgColor));

    Widget button = SizedBox(
      width: isFullWidth ? double.infinity : width,
      height: 52,
      child: ElevatedButton(
        onPressed: isDisabled ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: _bgColor,
          foregroundColor: _fgColor,
          disabledBackgroundColor: _bgColor,
          disabledForegroundColor: _fgColor,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: _borderSide,
          ),
        ),
        child: buttonChild,
      ),
    );

    if (isDisabled) {
      return Opacity(opacity: 0.5, child: button);
    }
    return button;
  }
}
