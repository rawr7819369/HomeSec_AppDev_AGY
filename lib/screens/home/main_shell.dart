import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_text_styles.dart';
import '../../providers/auth_provider.dart';
import '../../providers/event_provider.dart';
import 'home_screen.dart';
import '../admin/registered_faces_screen.dart';
import '../notifications/notifications_screen.dart';
import '../profile/profile_screen.dart';

/// App Shell — 4-tab BottomNavigationBar with IndexedStack.
/// Dark navy AppBar with avatar + greeting from AuthProvider.
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();
    final eventProvider = context.watch<EventProvider>();
    final user = authProvider.currentUser;
    final isAdmin = authProvider.isAdmin;
    final unreadCount = eventProvider.unreadCount;

    // Build screens list dynamically so the indices match the bottom nav items
    final List<Widget> screens = [
      const HomeScreen(),
      if (isAdmin) const RegisteredFacesScreen(),
      const NotificationsScreen(),
      const ProfileScreen(),
    ];

    // Clamp index to prevent out-of-bounds after role changes
    if (_currentIndex >= screens.length) {
      _currentIndex = 0;
    }

    return Scaffold(
      // ── AppBar: dark navy, avatar + greeting ──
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
                child: user?.photoUrl != null
                    ? CachedNetworkImage(
                        imageUrl: user!.photoUrl!,
                        placeholder: (ctx, url) => Container(
                          color: AppColors.cardDark,
                          child: const Icon(Icons.person,
                              color: AppColors.textSecondary),
                        ),
                        errorWidget: (ctx, url, err) => Container(
                          color: AppColors.cardDark,
                          child: const Icon(Icons.person,
                              color: AppColors.textSecondary),
                        ),
                        fit: BoxFit.cover,
                      )
                    : Container(
                        color: AppColors.cardDark,
                        child: const Icon(Icons.person,
                            color: AppColors.textSecondary),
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
                  'Hello, ${user?.name ?? 'User'}',
                  style: AppTextStyles.h4Dark,
                ),
                Text(
                  isAdmin ? 'Admin' : 'User',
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
            icon:
                const Icon(Icons.menu, color: AppColors.textOnDark, size: 28),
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
        children: screens,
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
          if (isAdmin)
            const BottomNavigationBarItem(
              icon: Icon(Icons.people_outline),
              activeIcon: Icon(Icons.people),
              label: 'Registered',
            ),
          // Events with unread badge
          BottomNavigationBarItem(
            icon: Badge(
              isLabelVisible: unreadCount > 0,
              label: Text(
                unreadCount.toString(),
                style: const TextStyle(fontSize: 10, color: Colors.white),
              ),
              backgroundColor: AppColors.danger,
              child: const Icon(Icons.notifications_outlined),
            ),
            activeIcon: Badge(
              isLabelVisible: unreadCount > 0,
              label: Text(
                unreadCount.toString(),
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
