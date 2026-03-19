import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';

/// HomeSec reusable text field component.
/// Handles password visibility toggle, validation, and themed borders.
class AppTextField extends StatefulWidget {
  final String label;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final bool isPassword;
  final IconData? trailingIcon;
  final TextInputType? keyboardType;
  final bool isDark;
  final String? hintText;

  const AppTextField({
    super.key,
    required this.label,
    this.controller,
    this.validator,
    this.isPassword = false,
    this.trailingIcon,
    this.keyboardType,
    this.isDark = false,
    this.hintText,
  });

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  bool _obscureText = true;

  @override
  Widget build(BuildContext context) {
    final fillColor =
        widget.isDark ? AppColors.cardDark.withValues(alpha: 0.6) : AppColors.backgroundInput;
    final labelColor =
        widget.isDark ? AppColors.textSecondary : AppColors.textSecondary;
    final textColor =
        widget.isDark ? AppColors.textOnDark : AppColors.textPrimary;

    return TextFormField(
      controller: widget.controller,
      validator: widget.validator,
      obscureText: widget.isPassword ? _obscureText : false,
      keyboardType: widget.keyboardType,
      style: TextStyle(color: textColor, fontSize: 14),
      decoration: InputDecoration(
        labelText: widget.label,
        hintText: widget.hintText,
        labelStyle: TextStyle(color: labelColor, fontSize: 14),
        filled: true,
        fillColor: fillColor,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: AppColors.borderDefault),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(
            color: widget.isDark
                ? Colors.white.withValues(alpha: 0.1)
                : AppColors.borderDefault,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(
            color: AppColors.accentTeal,
            width: 2,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: AppColors.danger),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: AppColors.danger, width: 2),
        ),
        suffixIcon: _buildSuffixIcon(textColor),
      ),
    );
  }

  Widget? _buildSuffixIcon(Color color) {
    if (widget.isPassword) {
      return IconButton(
        icon: Icon(
          _obscureText ? Icons.visibility_off_outlined : Icons.visibility_outlined,
          color: AppColors.textSecondary,
          size: 20,
        ),
        onPressed: () => setState(() => _obscureText = !_obscureText),
      );
    }
    if (widget.trailingIcon != null) {
      return Icon(widget.trailingIcon, color: AppColors.textSecondary, size: 20);
    }
    return null;
  }
}
