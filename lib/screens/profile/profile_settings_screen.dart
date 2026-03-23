import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_text_styles.dart';
import '../../providers/auth_provider.dart';
import '../../utils/router.dart';

/// Profile Settings — Personal Info / Security / Account Management sections.
/// Uses AuthProvider for user data instead of mock data.
class ProfileSettingsScreen extends StatelessWidget {
  const ProfileSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authProv = context.watch<AuthProvider>();
    final user = authProv.currentUser;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primaryDark,
        title: const Text('Profile Settings'),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: CircleAvatar(
              radius: 20,
              backgroundImage: user?.photoUrl != null
                  ? CachedNetworkImageProvider(user!.photoUrl!)
                  : null,
              backgroundColor: AppColors.cardDark,
              child: user?.photoUrl == null
                  ? const Icon(Icons.person, color: AppColors.textSecondary)
                  : null,
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Personal Info ──────────────────────────
            Text('Personal Info', style: AppTextStyles.h3),
            const SizedBox(height: 8),
            _SettingsGroup(children: [
              _SettingsRow(label: 'Name', value: user?.name ?? 'User'),
              _SettingsRow(label: 'Email', value: user?.email ?? ''),
              _SettingsRow(label: 'Phone', value: user?.phone ?? '—'),
            ]),
            const SizedBox(height: 20),

            // ── Security ──────────────────────────────
            Text('Security', style: AppTextStyles.h3),
            const SizedBox(height: 8),
            _SettingsGroup(children: [
              _SettingsRow(
                label: 'Password',
                value: '••••••••',
                onTap: () =>
                    Navigator.pushNamed(context, AppRouter.changePassword),
              ),
              _SettingsRow(label: 'Face ID', value: 'Face ID'),
              _SettingsRow(
                  label: 'Two-Factor Authentication', value: 'On'),
            ]),
            const SizedBox(height: 20),

            // ── Account Management ────────────────────
            Text('Account Management', style: AppTextStyles.h3),
            const SizedBox(height: 8),
            _SettingsGroup(children: const [
              _SettingsRow(label: 'Linked Accounts'),
              _SettingsRow(label: 'Delete Account'),
            ]),
          ],
        ),
      ),
    );
  }
}

class _SettingsGroup extends StatelessWidget {
  final List<Widget> children;
  const _SettingsGroup({required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.cardLight,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: List.generate(children.length, (i) {
          return Column(
            children: [
              children[i],
              if (i < children.length - 1)
                Divider(
                    height: 1,
                    color:
                        AppColors.borderDefault.withValues(alpha: 0.5)),
            ],
          );
        }),
      ),
    );
  }
}

class _SettingsRow extends StatelessWidget {
  final String label;
  final String? value;
  final VoidCallback? onTap;

  const _SettingsRow({required this.label, this.value, this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap ?? () {},
      child: Padding(
        padding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Expanded(
              child: Text(label,
                  style: AppTextStyles.body1
                      .copyWith(fontWeight: FontWeight.w500)),
            ),
            if (value != null)
              Text(value!,
                  style: AppTextStyles.body2
                      .copyWith(color: AppColors.textSecondary)),
            const SizedBox(width: 8),
            const Icon(Icons.chevron_right,
                color: AppColors.textSecondary, size: 20),
          ],
        ),
      ),
    );
  }
}
