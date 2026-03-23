import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_text_styles.dart';
import '../../providers/device_provider.dart';
import '../../providers/event_provider.dart';
import '../../widgets/home/camera_card_widget.dart';
import '../../widgets/common/secure_mode_toggle.dart';
import '../../utils/router.dart';

/// Home Screen — DeviceProvider for secure mode, EventProvider for recent events.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final deviceProv = context.watch<DeviceProvider>();
    final eventProv = context.watch<EventProvider>();
    final isSecure = deviceProv.device?.secureMode ?? false;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
      color: isSecure ? AppColors.primaryDark : AppColors.background,
      child: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ── Camera Card ──────────────────────────
                  Text(
                    'Alarm Cam',
                    style: isSecure
                        ? AppTextStyles.h3Dark
                        : AppTextStyles.h3,
                  ),
                  const SizedBox(height: 12),
                  CameraCardWidget(
                    onViewPressed: () =>
                        Navigator.pushNamed(context, AppRouter.cameraView),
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
                      isActive: isSecure,
                      onToggle: () =>
                          context.read<DeviceProvider>().toggleSecureMode(),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // ── Recent Events ────────────────────────
                  Text(
                    'Recent Events',
                    style: isSecure
                        ? AppTextStyles.h3Dark
                        : AppTextStyles.h3,
                  ),
                  const SizedBox(height: 12),
                  if (eventProv.isLoading)
                    const Center(child: CircularProgressIndicator())
                  else if (eventProv.events.isEmpty)
                    _buildEmptyEvents(isSecure)
                  else
                    ...eventProv.events.take(5).map(
                          (event) => _buildEventTile(event, isSecure),
                        ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyEvents(bool isSecure) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 24),
        child: Text(
          'No events yet',
          style: AppTextStyles.body1.copyWith(
            color: isSecure ? AppColors.textSecondary : AppColors.textSecondary,
          ),
        ),
      ),
    );
  }

  Widget _buildEventTile(dynamic event, bool isSecure) {
    final isUnknown = event.type == 'unknown';
    final iconData = isUnknown ? Icons.warning_rounded : Icons.directions_run;
    final iconColor = isUnknown ? AppColors.danger : AppColors.accentTeal;
    final bgColor = isSecure ? AppColors.cardDark : AppColors.cardLight;
    final textColor = isSecure ? AppColors.textOnDark : AppColors.textPrimary;
    final timeStr = DateFormat('h:mm a').format(event.timestamp);
    final displayName = event.faceName ?? 'Unknown';
    final message =
        isUnknown ? 'was detected at your door' : 'was recognized at your door';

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
                      text: '$displayName ',
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    TextSpan(text: message),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 8),
            Text(
              timeStr,
              style: AppTextStyles.caption.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
