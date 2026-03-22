import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_text_styles.dart';

/// Face card tile for the Registered Faces grid.
/// Shows avatar, name, Active/Inactive badge, and Edit link.
/// Matches Figma: white rounded card, centered content.
class FaceListTile extends StatelessWidget {
  final String name;
  final String avatarUrl;
  final String role;
  final bool isActive;
  final VoidCallback? onEditTap;

  const FaceListTile({
    super.key,
    required this.name,
    required this.avatarUrl,
    required this.role,
    this.isActive = true,
    this.onEditTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.cardLight,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Avatar
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: isActive ? AppColors.accentTeal : AppColors.textSecondary,
                width: 2,
              ),
            ),
            child: ClipOval(
              child: CachedNetworkImage(
                imageUrl: avatarUrl,
                fit: BoxFit.cover,
                placeholder: (ctx, url) => Container(
                  color: AppColors.cardDark,
                  child: const Icon(Icons.person, color: AppColors.textSecondary, size: 28),
                ),
                errorWidget: (ctx, url, err) => Container(
                  color: AppColors.cardDark,
                  child: const Icon(Icons.person, color: AppColors.textSecondary, size: 28),
                ),
              ),
            ),
          ),
          const SizedBox(height: 6),

          // Name
          Text(
            name,
            style: AppTextStyles.body2.copyWith(fontWeight: FontWeight.w600),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 4),

          // Status badge
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
            decoration: BoxDecoration(
              color: isActive ? AppColors.success : AppColors.textSecondary,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              isActive ? 'Active' : 'Inactive',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 10,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(height: 6),

          // Edit link
          Divider(height: 1, color: AppColors.borderDefault.withValues(alpha: 0.3)),
          InkWell(
            onTap: onEditTap,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Text(
                'Edit',
                style: AppTextStyles.caption.copyWith(
                  color: AppColors.primaryDark,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
