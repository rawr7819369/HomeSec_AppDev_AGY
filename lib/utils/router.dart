import 'package:flutter/material.dart';

// Screen imports — Splash & Welcome
import '../screens/splash/splash_screen.dart';
import '../screens/welcome/welcome_screen.dart';

// Auth screens
import '../screens/auth/login_screen.dart';
import '../screens/auth/signup_screen.dart';
import '../screens/auth/forgot_password_screen.dart';

// App shell
import '../screens/home/main_shell.dart';

// Home
import '../screens/home/home_screen.dart';

// Camera
import '../screens/camera/camera_view_screen.dart';
import '../screens/camera/warning_screen.dart';

// Admin
import '../screens/admin/registered_faces_screen.dart';
import '../screens/admin/face_registration_screen.dart';
import '../screens/admin/face_registration_form_screen.dart';

// Notifications
import '../screens/notifications/notifications_screen.dart';

// Profile
import '../screens/profile/profile_screen.dart';
import '../screens/profile/recordings_screen.dart';
import '../screens/profile/snapshots_screen.dart';
import '../screens/profile/profile_settings_screen.dart';
import '../screens/profile/change_password_screen.dart';
import '../screens/profile/message_center_screen.dart';
import '../screens/profile/help_center_screen.dart';

/// AppRouter — Named route registry.
/// No auth guards in Track A. All routes free to navigate.
class AppRouter {
  AppRouter._();

  // ── Route Name Constants ──────────────────────────────
  static const String splash = '/splash';
  static const String welcome = '/welcome';
  static const String login = '/login';
  static const String signup = '/signup';
  static const String forgotPassword = '/forgot-password';
  static const String home = '/home';
  static const String homeMain = '/home-main';
  static const String cameraView = '/camera-view';
  static const String warning = '/warning';
  static const String registeredFaces = '/registered-faces';
  static const String faceRegistration = '/face-registration';
  static const String faceRegistrationForm = '/face-registration-form';
  static const String notifications = '/notifications';
  static const String profile = '/profile';
  static const String recordings = '/recordings';
  static const String snapshots = '/snapshots';
  static const String profileSettings = '/profile-settings';
  static const String changePassword = '/change-password';
  static const String messageCenter = '/message-center';
  static const String helpCenter = '/help-center';

  // ── Route Generator ───────────────────────────────────
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return _buildRoute(const SplashScreen(), settings);
      case welcome:
        return _buildRoute(const WelcomeScreen(), settings);
      case login:
        return _buildRoute(const LoginScreen(), settings);
      case signup:
        return _buildRoute(const SignupScreen(), settings);
      case forgotPassword:
        return _buildRoute(const ForgotPasswordScreen(), settings);
      case home:
        return _buildRoute(const MainShell(), settings);
      case homeMain:
        return _buildRoute(const HomeScreen(), settings);
      case cameraView:
        return _buildRoute(const CameraViewScreen(), settings);
      case warning:
        return _buildRoute(const WarningScreen(), settings);
      case registeredFaces:
        return _buildRoute(const RegisteredFacesScreen(), settings);
      case faceRegistration:
        return _buildRoute(const FaceRegistrationScreen(), settings);
      case faceRegistrationForm:
        return _buildRoute(const FaceRegistrationFormScreen(), settings);
      case notifications:
        return _buildRoute(const NotificationsScreen(), settings);
      case profile:
        return _buildRoute(const ProfileScreen(), settings);
      case recordings:
        return _buildRoute(const RecordingsScreen(), settings);
      case snapshots:
        return _buildRoute(const SnapshotsScreen(), settings);
      case profileSettings:
        return _buildRoute(const ProfileSettingsScreen(), settings);
      case changePassword:
        return _buildRoute(const ChangePasswordScreen(), settings);
      case messageCenter:
        return _buildRoute(const MessageCenterScreen(), settings);
      case helpCenter:
        return _buildRoute(const HelpCenterScreen(), settings);
      default:
        return _buildRoute(const SplashScreen(), settings);
    }
  }

  static MaterialPageRoute<dynamic> _buildRoute(
    Widget page,
    RouteSettings settings,
  ) {
    return MaterialPageRoute(builder: (_) => page, settings: settings);
  }
}
