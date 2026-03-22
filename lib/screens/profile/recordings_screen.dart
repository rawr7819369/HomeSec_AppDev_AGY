import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_text_styles.dart';
import '../../constants/mock_data.dart';

/// Recordings Screen — list of camera recordings with thumbnail, title, time, duration.
/// Matches Figma: Date/Camera filter chips + recording cards with play icon.
class RecordingsScreen extends StatelessWidget {
  const RecordingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primaryDark,
        title: const Text('Camera Recordings'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // ── Filter chips ──────────────────────────────
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
            child: Row(
              children: [
                _FilterChip(label: 'Date', icon: Icons.keyboard_arrow_down),
                const SizedBox(width: 12),
                _FilterChip(label: 'Camera', icon: Icons.keyboard_arrow_down),
              ],
            ),
          ),
          // ── Recordings list ───────────────────────────
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              itemCount: MockData.mockRecordings.length,
              itemBuilder: (context, index) {
                final rec = MockData.mockRecordings[index];
                return _RecordingCard(
                  title: rec['title'] as String,
                  description: rec['description'] as String,
                  time: rec['time'] as String,
                  isNew: rec['isNew'] as bool,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final IconData icon;

  const _FilterChip({required this.label, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.primaryDark),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(label, style: AppTextStyles.body2.copyWith(fontWeight: FontWeight.w500)),
          const SizedBox(width: 4),
          Icon(icon, size: 18, color: AppColors.primaryDark),
        ],
      ),
    );
  }
}

class _RecordingCard extends StatelessWidget {
  final String title;
  final String description;
  final String time;
  final bool isNew;

  const _RecordingCard({
    required this.title,
    required this.description,
    required this.time,
    required this.isNew,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.cardLight,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            // Thumbnail placeholder
            Container(
              width: 120,
              height: 100,
              decoration: const BoxDecoration(
                color: AppColors.cardDark,
                borderRadius: BorderRadius.horizontal(left: Radius.circular(16)),
              ),
              child: const Center(
                child: Icon(Icons.videocam, color: AppColors.textSecondary, size: 32),
              ),
            ),
            // Info
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            description,
                            style: AppTextStyles.body1.copyWith(fontWeight: FontWeight.w600),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        if (isNew)
                          Container(
                            width: 8,
                            height: 8,
                            decoration: const BoxDecoration(
                              color: AppColors.accentTeal,
                              shape: BoxShape.circle,
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Today, $time',
                      style: AppTextStyles.caption,
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        const Icon(Icons.play_circle_outline, size: 18, color: AppColors.primaryDark),
                        const SizedBox(width: 4),
                        Text('0:30', style: AppTextStyles.caption),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
