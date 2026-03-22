import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_text_styles.dart';
import '../../constants/mock_data.dart';
import '../../utils/router.dart';

/// Profile Screen — "Me" tab. Shows avatar, name, role, and navigation tiles.
/// Matches Figma: avatar circle + name + role badge, then list of tiles.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
        child: Column(
          children: [
            // ── Avatar + Name ──────────────────────────────
            Container(
              width: 90,
              height: 90,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.accentTeal, width: 3),
              ),
              child: ClipOval(
                child: CachedNetworkImage(
                  imageUrl: MockData.mockAvatarUrl,
                  fit: BoxFit.cover,
                  placeholder: (ctx, url) => Container(
                    color: AppColors.cardDark,
                    child: const Icon(Icons.person, color: AppColors.textSecondary, size: 40),
                  ),
                  errorWidget: (ctx, url, err) => Container(
                    color: AppColors.cardDark,
                    child: const Icon(Icons.person, color: AppColors.textSecondary, size: 40),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(MockData.mockUserName, style: AppTextStyles.h3),
            const SizedBox(height: 4),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.accentTeal.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                MockData.mockUserRole == 'admin' ? 'Admin' : 'User',
                style: AppTextStyles.caption.copyWith(
                  color: AppColors.accentTeal,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(height: 24),

            // ── Menu Tiles ─────────────────────────────────
            _ProfileTile(
              icon: Icons.videocam_outlined,
              label: 'Camera Recordings',
              onTap: () => Navigator.pushNamed(context, AppRouter.recordings),
            ),
            _ProfileTile(
              icon: Icons.photo_library_outlined,
              label: 'Snapshots',
              onTap: () => Navigator.pushNamed(context, AppRouter.snapshots),
            ),
            _ProfileTile(
              icon: Icons.person_outline,
              label: 'Profile Settings',
              onTap: () => Navigator.pushNamed(context, AppRouter.profileSettings),
            ),
            _ProfileTile(
              icon: Icons.mail_outline,
              label: 'Message Center',
              onTap: () => Navigator.pushNamed(context, AppRouter.messageCenter),
            ),
            _ProfileTile(
              icon: Icons.help_outline,
              label: 'Help Center',
              onTap: () => Navigator.pushNamed(context, AppRouter.helpCenter),
            ),
            const SizedBox(height: 16),
            // Logout
            _ProfileTile(
              icon: Icons.logout,
              label: 'Log Out',
              iconColor: AppColors.danger,
              labelColor: AppColors.danger,
              onTap: () => Navigator.pushNamedAndRemoveUntil(
                context, AppRouter.welcome, (route) => false,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProfileTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color? iconColor;
  final Color? labelColor;

  const _ProfileTile({
    required this.icon,
    required this.label,
    required this.onTap,
    this.iconColor,
    this.labelColor,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: AppColors.cardLight,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            child: Row(
              children: [
                Icon(icon, color: iconColor ?? AppColors.primaryDark, size: 24),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(
                    label,
                    style: AppTextStyles.body1.copyWith(
                      color: labelColor ?? AppColors.textPrimary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                Icon(Icons.chevron_right, color: AppColors.textSecondary, size: 22),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
