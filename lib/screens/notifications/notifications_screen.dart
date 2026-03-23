import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_text_styles.dart';
import '../../providers/event_provider.dart';
import '../../widgets/common/shimmer_list_tile.dart';
import '../../widgets/common/empty_state_widget.dart';

/// Notification Center — real-time events from EventProvider.
/// Shows event cards with type-specific icons, unread dots, mark-all-read button.
class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final eventProv = context.watch<EventProvider>();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Notification Center', style: AppTextStyles.h2),
                if (eventProv.unreadCount > 0)
                  TextButton(
                    onPressed: () => eventProv.markAllRead(),
                    child: Text(
                      'Mark all read',
                      style: AppTextStyles.body2.copyWith(
                        color: AppColors.accentTeal,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          Expanded(
            child: eventProv.isLoading
                ? ListView(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 4),
                    children: List.generate(
                        4, (_) => const ShimmerListTile()),
                  )
                : eventProv.events.isEmpty
                    ? const EmptyStateWidget(
                        icon: Icons.notifications_off_outlined,
                        title: 'No events yet',
                        subtitle:
                            'Security events will appear here when detected.',
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 4),
                        itemCount: eventProv.events.length,
                        itemBuilder: (context, index) {
                          final event = eventProv.events[index];
                          return _NotificationCard(
                            icon: event.isUnknown
                                ? Icons.warning_rounded
                                : event.type == 'recognized'
                                    ? Icons.face
                                    : Icons.notifications_outlined,
                            title: event.isUnknown
                                ? 'Unknown Face Detected'
                                : 'Face Recognized',
                            body: event.isUnknown
                                ? 'An unregistered face was detected at your door.'
                                : '${event.faceName ?? 'Someone'} was recognized.',
                            time: _formatTime(event.timestamp),
                            isUnread: !event.read,
                            onTap: () => eventProv.markRead(event.eventId),
                          );
                        },
                      ),
          ),
        ],
      ),
    );
  }

  String _formatTime(DateTime timestamp) {
    final now = DateTime.now();
    final diff = now.difference(timestamp);
    if (diff.inMinutes < 1) return 'Just now';
    if (diff.inMinutes < 60) return '${diff.inMinutes} min ago';
    if (diff.inHours < 24) return '${diff.inHours} hr ago';
    return DateFormat('MMM d, h:mm a').format(timestamp);
  }
}

class _NotificationCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String body;
  final String time;
  final bool isUnread;
  final VoidCallback? onTap;

  const _NotificationCard({
    required this.icon,
    required this.title,
    required this.body,
    required this.time,
    required this.isUnread,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.cardLight,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.04),
                blurRadius: 6,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, color: AppColors.primaryDark, size: 28),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            title,
                            style: AppTextStyles.body1
                                .copyWith(fontWeight: FontWeight.w700),
                          ),
                        ),
                        Text(time, style: AppTextStyles.caption),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(body,
                        style: AppTextStyles.body2
                            .copyWith(color: AppColors.textSecondary)),
                  ],
                ),
              ),
              if (isUnread) ...[
                const SizedBox(width: 8),
                Container(
                  width: 10,
                  height: 10,
                  decoration: const BoxDecoration(
                    color: AppColors.accentTeal,
                    shape: BoxShape.circle,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
