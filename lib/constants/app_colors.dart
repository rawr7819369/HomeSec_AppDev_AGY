import 'package:flutter/material.dart';

/// HomeSec Design System — Color Constants
/// NEVER use hardcoded hex values in screens or widgets.
/// Always reference AppColors constants.
class AppColors {
  AppColors._();

  // ── Primary ──────────────────────────────────────────
  static const Color primaryDark = Color(0xFF0D1B2A);
  static const Color cardDark = Color(0xFF152336);
  static const Color accentTeal = Color(0xFF00C9B1);

  // ── Background ───────────────────────────────────────
  static const Color background = Color(0xFFE8F4F8);
  static const Color backgroundInput = Color(0xFFF0F4F8);
  static const Color cardLight = Color(0xFFFFFFFF);

  // ── Text ─────────────────────────────────────────────
  static const Color textOnDark = Color(0xFFFFFFFF);
  static const Color textPrimary = Color(0xFF0D1B2A);
  static const Color textSecondary = Color(0xFF8A9BB0);

  // ── Semantic ─────────────────────────────────────────
  static const Color danger = Color(0xFFE53935);
  static const Color success = Color(0xFF00C853);
  static const Color warning = Color(0xFFFFB300);

  // ── Dividers / Borders ───────────────────────────────
  static const Color divider = Color(0xFFDDE6EF);
  static const Color borderDefault = Color(0xFFCDD8E3);
  static const Color borderFocused = Color(0xFF00C9B1);
}
