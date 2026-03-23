import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_text_styles.dart';
import '../../providers/auth_provider.dart';
import '../../providers/recording_provider.dart';
import '../../widgets/common/shimmer_list_tile.dart';
import '../../widgets/common/empty_state_widget.dart';

/// Recordings Screen — real-time list from RecordingProvider.
class RecordingsScreen extends StatefulWidget {
  const RecordingsScreen({super.key});

  @override
  State<RecordingsScreen> createState() => _RecordingsScreenState();
}

class _RecordingsScreenState extends State<RecordingsScreen> {
  @override
  void initState() {
    super.initState();
    // Initialize recording streams for the current user
    final uid = context.read<AuthProvider>().currentUser?.uid;
    if (uid != null) {
      context.read<RecordingProvider>().init(uid);
    }
  }

  @override
  Widget build(BuildContext context) {
    final recProv = context.watch<RecordingProvider>();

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
                _FilterChip(
                    label: 'Date', icon: Icons.keyboard_arrow_down),
                const SizedBox(width: 12),
                _FilterChip(
                    label: 'Camera', icon: Icons.keyboard_arrow_down),
              ],
            ),
          ),
          // ── Recordings list ───────────────────────────
          Expanded(
            child: recProv.isLoading
                ? ListView(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 8),
                    children: List.generate(
                        3, (_) => const ShimmerListTile()),
                  )
                : recProv.recordings.isEmpty
                    ? const EmptyStateWidget(
                        icon: Icons.videocam_off_outlined,
                        title: 'No recordings yet',
                        subtitle:
                            'Camera recordings will appear here.',
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 8),
                        itemCount: recProv.recordings.length,
                        itemBuilder: (context, index) {
                          final rec = recProv.recordings[index];
                          return _RecordingCard(
                            title: rec.description,
                            description: rec.description,
                            time: DateFormat('h:mm a')
                                .format(rec.createdAt),
                            duration: rec.formattedDuration,
                            isNew: index == 0,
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
          Text(label,
              style: AppTextStyles.body2
                  .copyWith(fontWeight: FontWeight.w500)),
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
  final String duration;
  final bool isNew;

  const _RecordingCard({
    required this.title,
    required this.description,
    required this.time,
    required this.duration,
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
                borderRadius:
                    BorderRadius.horizontal(left: Radius.circular(16)),
              ),
              child: const Center(
                child: Icon(Icons.videocam,
                    color: AppColors.textSecondary, size: 32),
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
                            style: AppTextStyles.body1
                                .copyWith(fontWeight: FontWeight.w600),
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
                        const Icon(Icons.play_circle_outline,
                            size: 18, color: AppColors.primaryDark),
                        const SizedBox(width: 4),
                        Text(duration, style: AppTextStyles.caption),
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
