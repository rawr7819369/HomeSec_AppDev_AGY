import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_text_styles.dart';
import '../../widgets/common/app_button.dart';

/// Security Help Center — searchable FAQ categories + Contact Support.
/// Matches Figma: search bar + Getting Started / Camera Setup / Troubleshooting cards.
class HelpCenterScreen extends StatelessWidget {
  const HelpCenterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primaryDark,
        title: const Text('Security Help Center'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.menu, color: AppColors.textOnDark),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          // ── Search Bar ──────────────────────────────
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search help articles...',
                prefixIcon: const Icon(Icons.search, color: AppColors.textSecondary),
                filled: true,
                fillColor: AppColors.cardLight,
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          // ── FAQ Categories ──────────────────────────
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  _HelpCategory(
                    title: 'Getting Started',
                    items: const ['Quick start guide', 'Account setup', 'Adding a new device'],
                  ),
                  const SizedBox(height: 12),
                  _HelpCategory(
                    title: 'Camera Setup',
                    items: const ['Mounting your camera', 'Connecting to Wi-Fi', 'Adjusting settings'],
                  ),
                  const SizedBox(height: 12),
                  _HelpCategory(
                    title: 'Troubleshooting',
                    items: const ['Camera offline', 'Notification issues', 'Resetting device'],
                  ),
                  const SizedBox(height: 20),
                  AppButton(
                    label: 'Contact Support',
                    onPressed: () {},
                    isFullWidth: true,
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HelpCategory extends StatelessWidget {
  final String title;
  final List<String> items;

  const _HelpCategory({required this.title, required this.items});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardLight,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: AppTextStyles.h4.copyWith(color: AppColors.primaryDark),
          ),
          const SizedBox(height: 8),
          ...items.map((item) => Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Text(item, style: AppTextStyles.body2),
              )),
        ],
      ),
    );
  }
}
