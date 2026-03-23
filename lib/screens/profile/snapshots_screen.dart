import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_text_styles.dart';
import '../../providers/auth_provider.dart';
import '../../providers/recording_provider.dart';
import '../../widgets/common/shimmer_list_tile.dart';
import '../../widgets/common/empty_state_widget.dart';

/// Snapshots Screen — real-time grid from RecordingProvider.
class SnapshotsScreen extends StatefulWidget {
  const SnapshotsScreen({super.key});

  @override
  State<SnapshotsScreen> createState() => _SnapshotsScreenState();
}

class _SnapshotsScreenState extends State<SnapshotsScreen> {
  @override
  void initState() {
    super.initState();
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
        title: const Text('Snapshots'),
        centerTitle: true,
      ),
      body: recProv.isLoading
          ? GridView.builder(
              padding: const EdgeInsets.all(20),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.2,
              ),
              itemCount: 4,
              itemBuilder: (_, __) => const ShimmerListTile(),
            )
          : recProv.snapshots.isEmpty
              ? const EmptyStateWidget(
                  icon: Icons.photo_library_outlined,
                  title: 'No snapshots yet',
                  subtitle: 'Camera snapshots will appear here.',
                )
              : GridView.builder(
                  padding: const EdgeInsets.all(20),
                  gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 1.2,
                  ),
                  itemCount: recProv.snapshots.length,
                  itemBuilder: (context, index) {
                    final snap = recProv.snapshots[index];
                    return Container(
                      decoration: BoxDecoration(
                        color: AppColors.cardLight,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color:
                                Colors.black.withValues(alpha: 0.05),
                            blurRadius: 6,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Column(
                          children: [
                            Expanded(
                              child: snap.imageUrl != null
                                  ? CachedNetworkImage(
                                      imageUrl: snap.imageUrl!,
                                      fit: BoxFit.cover,
                                      width: double.infinity,
                                      placeholder: (_, __) =>
                                          Container(
                                        color: AppColors.cardDark,
                                        child: const Center(
                                          child: Icon(Icons.image,
                                              color: AppColors
                                                  .textSecondary,
                                              size: 32),
                                        ),
                                      ),
                                      errorWidget: (_, __, ___) =>
                                          Container(
                                        color: AppColors.cardDark,
                                        child: const Center(
                                          child: Icon(Icons.image,
                                              color: AppColors
                                                  .textSecondary,
                                              size: 32),
                                        ),
                                      ),
                                    )
                                  : Container(
                                      width: double.infinity,
                                      color: AppColors.cardDark,
                                      child: const Center(
                                        child: Icon(Icons.image,
                                            color:
                                                AppColors.textSecondary,
                                            size: 32),
                                      ),
                                    ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8),
                              child: Text(
                                DateFormat('MMM d, h:mm a')
                                    .format(snap.createdAt),
                                style: AppTextStyles.caption.copyWith(
                                    fontWeight: FontWeight.w500),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
    );
  }
}
