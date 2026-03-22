import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_text_styles.dart';

/// Message Center — expandable message cards with icon, title, body, time.
/// Matches Figma: cards with mail/bell/wrench icons + expand chevrons.
class MessageCenterScreen extends StatelessWidget {
  const MessageCenterScreen({super.key});

  static const List<Map<String, dynamic>> _mockMessages = [
    {
      'icon': Icons.mail_outline,
      'title': 'Security System Update:',
      'body': 'New firmware available.',
      'time': 'Now',
    },
    {
      'icon': Icons.notifications_outlined,
      'title': 'Motion Detected:',
      'body': 'Living Room camera. Review footage.',
      'time': '2 min ago',
    },
    {
      'icon': Icons.build_outlined,
      'title': 'Maintenance Scheduled:',
      'body': 'Routine checkup on Feb 20.',
      'time': 'Yesterday',
    },
    {
      'icon': Icons.build_outlined,
      'title': 'Maintenance Scheduled:',
      'body': 'Routine checkup on Feb 20.',
      'time': 'Yesterday',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primaryDark,
        title: const Text('Message Center'),
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
        itemCount: _mockMessages.length,
        itemBuilder: (context, index) {
          final msg = _mockMessages[index];
          return _MessageCard(
            icon: msg['icon'] as IconData,
            title: msg['title'] as String,
            body: msg['body'] as String,
            time: msg['time'] as String,
          );
        },
      ),
    );
  }
}

class _MessageCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String body;
  final String time;

  const _MessageCard({
    required this.icon,
    required this.title,
    required this.body,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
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
            const SizedBox(width: 8),
            const Icon(Icons.keyboard_arrow_down, color: AppColors.textSecondary, size: 22),
          ],
        ),
      ),
    );
  }
}
