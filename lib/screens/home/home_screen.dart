import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_text_styles.dart';
import '../../constants/mock_data.dart';
import '../../widgets/home/camera_card_widget.dart';
import '../../widgets/common/secure_mode_toggle.dart';
import '../../utils/router.dart';

/// Home Screen — visitor / secure mode toggle, camera preview, recent events.
/// Matches Figma: "Alarm Cam" card + "SECURE MODE" toggle + "Recent Events" list.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _secureMode = MockData.mockSecureMode;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
      color: _secureMode ? AppColors.primaryDark : AppColors.background,
      child: Column(
        children: [
          // ── Scrollable Content ──────────────────────────
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ── Camera Card ──────────────────────────
                  Text(
                    'Alarm Cam',
                    style: _secureMode
                        ? AppTextStyles.h3Dark
                        : AppTextStyles.h3,
                  ),
                  const SizedBox(height: 12),
                  CameraCardWidget(
                    onViewPressed: () => Navigator.pushNamed(context, AppRouter.cameraView),
                    onSnapshotPressed: () {
                      // TODO: capture snapshot
                    },
                    onSettingsPressed: () {
                      // TODO: open camera settings
                    },
                  ),
                  const SizedBox(height: 20),

                  // ── Secure Mode Card ─────────────────────
                  Container(
                    decoration: BoxDecoration(
                      color: AppColors.cardLight,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.06),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: SecureModeToggle(
                      isActive: _secureMode,
                      onToggle: () => setState(() => _secureMode = !_secureMode),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // ── Recent Events ────────────────────────
                  Text(
                    'Recent Events',
                    style: _secureMode
                        ? AppTextStyles.h3Dark
                        : AppTextStyles.h3,
                  ),
                  const SizedBox(height: 12),
                  ...MockData.mockEvents.map((event) => _buildEventTile(event)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEventTile(Map<String, dynamic> event) {
    final isUnknown = event['type'] == 'unknown';
    final iconData = isUnknown ? Icons.warning_rounded : Icons.directions_run;
    final iconColor = isUnknown ? AppColors.danger : AppColors.accentTeal;
    final bgColor = _secureMode
        ? AppColors.cardDark
        : AppColors.cardLight;
    final textColor = _secureMode
        ? AppColors.textOnDark
        : AppColors.textPrimary;

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(12),
          border: isUnknown
              ? Border.all(color: AppColors.danger.withValues(alpha: 0.3))
              : null,
        ),
        child: Row(
          children: [
            Icon(iconData, color: iconColor, size: 24),
            const SizedBox(width: 12),
            Expanded(
              child: RichText(
                text: TextSpan(
                  style: AppTextStyles.body1.copyWith(color: textColor),
                  children: [
                    TextSpan(
                      text: '${event['name']} ',
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    TextSpan(text: event['message']),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 8),
            Text(
              event['time'] as String,
              style: AppTextStyles.caption.copyWith(
                color: _secureMode
                    ? AppColors.textSecondary
                    : AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
