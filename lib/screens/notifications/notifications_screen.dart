import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_text_styles.dart';

/// Notification Center — list of notification cards with icon, title, body, time, unread dot.
/// Matches Figma: cards with bell/camera/lock icons + blue unread dots.
class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  static const List<Map<String, dynamic>> _mockNotifications = [
    {
      'icon': Icons.notifications_outlined,
      'title': 'System Update',
      'body': 'New firmware available for Alarm Cam.',
      'time': '2 min ago',
      'unread': true,
    },
    {
      'icon': Icons.videocam_outlined,
      'title': 'Motion Detected',
      'body': 'Living Room camera.',
      'time': '15 min ago',
      'unread': true,
    },
    {
      'icon': Icons.videocam_outlined,
      'title': 'Doorbell Rang',
      'body': 'Front Door.',
      'time': '1 hr ago',
      'unread': false,
    },
    {
      'icon': Icons.lock_outlined,
      'title': 'Secure Mode Activated',
      'body': "By user 'Bean'.",
      'time': '2 hrs ago',
      'unread': false,
    },
    {
      'icon': Icons.notifications_outlined,
      'title': 'Device Offline',
      'body': 'Garage Sensor connection lost.',
      'time': 'Yesterday, 8:30 PM',
      'unread': false,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
            child: Text('Notification Center', style: AppTextStyles.h2),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
              itemCount: _mockNotifications.length,
              itemBuilder: (context, index) {
                final n = _mockNotifications[index];
                return _NotificationCard(
                  icon: n['icon'] as IconData,
                  title: n['title'] as String,
                  body: n['body'] as String,
                  time: n['time'] as String,
                  isUnread: n['unread'] as bool,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _NotificationCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String body;
  final String time;
  final bool isUnread;

  const _NotificationCard({
    required this.icon,
    required this.title,
    required this.body,
    required this.time,
    required this.isUnread,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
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
                          style: AppTextStyles.body1.copyWith(fontWeight: FontWeight.w700),
                        ),
                      ),
                      Text(time, style: AppTextStyles.caption),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(body, style: AppTextStyles.body2.copyWith(color: AppColors.textSecondary)),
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
    );
  }
}
