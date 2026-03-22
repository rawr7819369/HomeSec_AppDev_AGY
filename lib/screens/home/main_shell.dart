import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_text_styles.dart';
import '../../constants/mock_data.dart';
import 'home_screen.dart';
import '../admin/registered_faces_screen.dart';
import '../notifications/notifications_screen.dart';
import '../profile/profile_screen.dart';

/// App Shell — 4-tab BottomNavigationBar with IndexedStack.
/// Dark navy AppBar with avatar + greeting.
/// Matches Figma: Home / Registered / Events / Me
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentIndex = 0;

  // Mock admin flag for Track A
  final bool _isAdmin = true;

  // Mock unread events count
  final int _unreadCount = 3;

  final List<Widget> _screens = const [
    HomeScreen(),
    RegisteredFacesScreen(),
    NotificationsScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ── AppBar: dark navy, avatar + greeting + hamburger ──
      appBar: AppBar(
        backgroundColor: AppColors.primaryDark,
        elevation: 0,
        toolbarHeight: 80,
        automaticallyImplyLeading: false,
        title: Row(
          children: [
            // Avatar
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.accentTeal, width: 2),
              ),
              child: ClipOval(
                child: CachedNetworkImage(
                  imageUrl: MockData.mockAvatarUrl,
                  placeholder: (ctx, url) => Container(
                    color: AppColors.cardDark,
                    child: const Icon(Icons.person, color: AppColors.textSecondary),
                  ),
                  errorWidget: (ctx, url, err) => Container(
                    color: AppColors.cardDark,
                    child: const Icon(Icons.person, color: AppColors.textSecondary),
                  ),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(width: 12),
            // Greeting
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Hello, ${MockData.mockUserName}',
                  style: AppTextStyles.h4Dark,
                ),
                Text(
                  MockData.mockUserRole == 'admin' ? 'Admin' : 'User',
                  style: AppTextStyles.captionDark.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.menu, color: AppColors.textOnDark, size: 28),
            onPressed: () {
              // TODO: open drawer or settings menu
            },
          ),
          const SizedBox(width: 4),
        ],
      ),

      // ── Body: IndexedStack keeps tab state alive ──
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),

      // ── Bottom Navigation Bar ──
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        backgroundColor: AppColors.primaryDark,
        selectedItemColor: AppColors.accentTeal,
        unselectedItemColor: AppColors.textSecondary,
        type: BottomNavigationBarType.fixed,
        selectedFontSize: 12,
        unselectedFontSize: 12,
        items: [
          const BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          // Registered — only visible if admin
          if (_isAdmin)
            const BottomNavigationBarItem(
              icon: Icon(Icons.people_outline),
              activeIcon: Icon(Icons.people),
              label: 'Registered',
            ),
          // Events with unread badge
          BottomNavigationBarItem(
            icon: Badge(
              isLabelVisible: _unreadCount > 0,
              label: Text(
                _unreadCount.toString(),
                style: const TextStyle(fontSize: 10, color: Colors.white),
              ),
              backgroundColor: AppColors.danger,
              child: const Icon(Icons.notifications_outlined),
            ),
            activeIcon: Badge(
              isLabelVisible: _unreadCount > 0,
              label: Text(
                _unreadCount.toString(),
                style: const TextStyle(fontSize: 10, color: Colors.white),
              ),
              backgroundColor: AppColors.danger,
              child: const Icon(Icons.notifications),
            ),
            label: 'Events',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Me',
          ),
        ],
      ),
    );
  }
}
