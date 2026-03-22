# 🏠 HOMESEC — MASTER PROMPT GUIDE
## Google Antigravity IDE · Claude Sonnet/Opus 4.6 Backend
## App-First Strategy: UI/UX → Firebase → Python → Arduino

---

> ## HOW TO USE THIS IN ANTIGRAVITY
>
> **Step 1 — Set up the Skill file** (do this ONCE before anything else):
> Copy the content of PROMPT 0 into `.agents/skills/homesec/SKILL.md`
> Antigravity will auto-load this as persistent context for every agent session.
>
> **Step 2 — Choose your model:**
> In Agent Manager → Model → select Claude Sonnet 4.6 (daily work)
> or Claude Opus 4.6 (complex multi-file reasoning)
>
> **Step 3 — Choose your mode per task:**
> - PLANNING MODE → for new phases, architecture decisions, multi-file generation
> - FAST MODE → for quick fixes, single-file edits, debugging
>
> **Step 4 — Use Manager View for parallel work:**
> You can run multiple agents simultaneously in Manager View.
> Example: Agent 1 builds auth screens while Agent 2 builds widgets.
>
> **Step 5 — Verify Artifacts before confirming:**
> Antigravity generates Artifacts (task lists, implementation plans, file diffs).
> Always READ the plan Artifact before saying "confirm" — catch mistakes early.
>
> **Step 6 — Update todo.md** after each phase completes.

---

---

# ═══════════════════════════════════════════════════
# PROMPT 0 — ANTIGRAVITY SKILL FILE
# Save as: .agents/skills/homesec/SKILL.md
# ═══════════════════════════════════════════════════

```markdown
---
name: homesec-project-context
description: >
  Load this skill for ANY task on the HomeSec Flutter project.
  Contains full project context, design system, architecture rules,
  and coding standards. Always apply these rules automatically.
---

# HomeSec Project — Persistent Agent Context

## What is HomeSec?
HomeSec is a Flutter mobile security app integrated with Firebase and Arduino IoT.
It uses face recognition (Python service) to detect registered vs unknown faces,
sends real-time push notifications, and controls hardware (alarm, smart lights)
through an Arduino ESP32-CAM device.

## Current Build Strategy (CRITICAL — follow this order)
1. TRACK A (Phases 1–5): Build ALL screens with mock data first. Zero Firebase.
2. TRACK B (Phases 6–9): Replace mock data with Firebase. Wire all services.
3. TRACK C (Phase 10): Python face recognition service.
4. TRACK D (Phases 11–12): Arduino/ESP32-CAM firmware.
5. TRACK E (Phase 13): Polish and production build.

NEVER add Firebase imports during Track A.
NEVER add Arduino code before Gate 2 passes.
Always check todo.md for current phase before writing any code.

## Design System — ALWAYS Apply
- Primary Dark:  #0D1B2A (AppBar, dark cards, primary buttons)
- Accent Teal:   #00C9B1 (links, active icons, focus borders)
- Background:    #E8F4F8 (screen backgrounds)
- Card Dark:     #152336 (login/signup card)
- Text On Dark:  #FFFFFF
- Text Secondary:#8A9BB0
- Danger Red:    #E53935 (warnings, delete, unknown face)
- Success Green: #00C853 (confirmed, recognized face)
- Font:          GoogleFonts.poppins() — ALWAYS
- Border Radius: 16px cards / 12px buttons / 8px inputs

## Flutter Code Standards
- Every screen is its own file under lib/screens/{feature}/
- Services ONLY in lib/services/ — screens never call Firebase directly
- State via Provider — use ChangeNotifier, never setState for business logic
- All models have fromJson/toJson and copyWith
- Every async operation has: loading state, success state, error state
- Use const constructors everywhere possible
- Extract every widget >20 lines into its own class or file
- All text uses AppTextStyles constants — no hardcoded TextStyle in screens
- All colors use AppColors constants — no hardcoded hex in screens
- All routes use named routes from router.dart — no MaterialPageRoute inline

## Mock Data Rules (Track A only)
- All mock data lives ONLY in lib/constants/mock_data.dart
- Screens receive mock data as constructor parameters or from static getters
- No Provider, no StreamBuilder, no FutureBuilder in Track A
- Use simple StatefulWidget with local state for toggle demos

## File Naming
- Screens: snake_case_screen.dart
- Widgets: snake_case_widget.dart or snake_case.dart
- Models: snake_case_model.dart
- Services: snake_case_service.dart
- Providers: snake_case_provider.dart

## Folder Structure (reference)
lib/
  main.dart
  constants/ (app_colors, app_text_styles, app_theme, mock_data)
  models/ (user, face, event, recording, snapshot, device)
  providers/ (auth, device, face, event, recording)
  services/ (auth, firestore, storage, realtime_db, fcm)
  utils/ (router.dart)
  screens/ (splash, welcome, auth, home, camera, admin, profile, notifications)
  widgets/ (common, home, admin, shared)
```

---

---

# ═══════════════════════════════════════════════════
# PROMPT 1 — PROJECT SCAFFOLD & DESIGN SYSTEM
# Mode: PLANNING (let agent generate Artifact plan first)
# Covers: todo.md Phase 1
# ═══════════════════════════════════════════════════

```
@todo.md

You are starting the HomeSec Flutter project from scratch. Complete Phase 1 of todo.md.
Use PLANNING MODE — generate an implementation plan Artifact first, then execute.
Model: Claude Sonnet 4.6

## YOUR TASKS

### 1. pubspec.yaml
Create with ONLY these packages (NO Firebase packages yet — Track A only):
  camera: ^0.11.x
  image_picker: ^1.x
  video_player: ^2.x
  http: ^1.x
  flutter_svg: ^2.x
  cached_network_image: ^3.x
  shimmer: ^3.x
  google_fonts: ^6.x
  lottie: ^3.x
  intl: ^0.19.x
  uuid: ^4.x
  shared_preferences: ^2.x
  permission_handler: ^11.x
  google_mlkit_face_detection: ^0.11.x

Assets section:
  assets:
    - assets/images/
    - assets/animations/

### 2. Create ALL folders and placeholder dart files
Every folder and file listed in the SKILL.md folder structure.
Placeholder files should have: correct class name, a // TODO comment, and basic imports.

### 3. lib/constants/app_colors.dart — COMPLETE implementation
```dart
class AppColors {
  // Primary
  static const Color primaryDark = Color(0xFF0D1B2A);
  static const Color cardDark = Color(0xFF152336);
  static const Color accentTeal = Color(0xFF00C9B1);
  // Background
  static const Color background = Color(0xFFE8F4F8);
  static const Color cardLight = Color(0xFFFFFFFF);
  // Text
  static const Color textOnDark = Color(0xFFFFFFFF);
  static const Color textPrimary = Color(0xFF0D1B2A);
  static const Color textSecondary = Color(0xFF8A9BB0);
  // Semantic
  static const Color danger = Color(0xFFE53935);
  static const Color success = Color(0xFF00C853);
  static const Color warning = Color(0xFFFFB300);
}
```

### 4. lib/constants/app_text_styles.dart — COMPLETE implementation
All using GoogleFonts.poppins():
  h1: 28px weight 700
  h2: 22px weight 700
  h3: 18px weight 600
  h4: 16px weight 600
  body1: 14px weight 400
  body2: 12px weight 400
  button: 16px weight 600 letterSpacing 0.5
  caption: 11px weight 400
  label: 13px weight 500
Each with light (textPrimary) and dark (textOnDark) variant.

### 5. lib/constants/app_theme.dart — COMPLETE implementation
lightTheme ThemeData:
  - scaffoldBg: AppColors.background
  - AppBarTheme: bg=#0D1B2A, centerTitle=false, elevation=0
  - ElevatedButtonTheme: bg=#0D1B2A, foreground=white, radius=12, height=52
  - InputDecorationTheme: filled=true, fillColor=#F0F4F8, border=OutlineInputBorder
    radius=8, focusedBorder teal color
  - BottomNavigationBarTheme: bg=#0D1B2A, selected=#00C9B1, unselected=#8A9BB0
  - CardTheme: radius=16, color=white, elevation=2

### 6. lib/constants/mock_data.dart — COMPLETE implementation
Create static mock objects for ALL data types:
```dart
class MockData {
  // User
  static const String mockUserName = 'Bean';
  static const String mockUserEmail = 'bean@gmail.com';
  static const String mockUserRole = 'admin';
  static const String mockAvatarUrl = 'https://i.pravatar.cc/150?img=3';

  // Faces (for registered faces screen)
  static final List<Map<String, dynamic>> mockFaces = [
    {'name': 'Amuel', 'role': 'Admin', 'registeredAt': '10:45 PM',
     'avatarUrl': 'https://i.pravatar.cc/150?img=8'},
    {'name': 'Bean', 'role': 'Admin', 'registeredAt': '11:45 PM',
     'avatarUrl': 'https://i.pravatar.cc/150?img=3'},
  ];

  // Events (recognized + unknown)
  static final List<Map<String, dynamic>> mockEvents = [
    {'type': 'recognized', 'name': 'Bean', 'time': '10:40 PM',
     'message': 'has been detected on the camera.'},
    {'type': 'unknown', 'name': 'Unknown Person', 'time': '10:43 PM',
     'message': 'has been detected on the camera.'},
  ];

  // Recordings
  static final List<Map<String, dynamic>> mockRecordings = [
    {'title': 'Recording 1', 'description': 'Description here',
     'time': 'labeled', 'isNew': true},
  ];

  // Snapshots
  static final List<Map<String, dynamic>> mockSnapshots = [
    {'title': 'Photo 1', 'imageUrl': null},
  ];

  // Messages
  static final List<Map<String, dynamic>> mockMessages = [
    {'title': 'System Update', 'body': 'HomeSec v2.0 is available.', 'read': false},
  ];

  // Device state
  static const bool mockSecureMode = false;
  static const bool mockLightState = false;
  static const bool mockAlarmState = false;

  // Camera stream (placeholder)
  static const String mockStreamUrl = '';
  static const String mockLastSeen = '03/18/2026 22:36:00';
}
```

### 7. lib/utils/router.dart — COMPLETE implementation
Named routes for every screen. No auth guards yet.
Initial route: '/splash'

### 8. main.dart — COMPLETE implementation
- MaterialApp with theme + routes
- No Firebase.initializeApp() yet
- Initial route '/splash'
- Import google_fonts and call GoogleFonts.config.allowRuntimeFetching = false

Output all files completely. After generating, update the Artifact checklist for Phase 1.
```

---

---

# ═══════════════════════════════════════════════════
# PROMPT 2 — AUTH SCREENS UI
# Mode: PLANNING → parallel agents recommended
# Manager View: Agent 1 = common widgets | Agent 2 = auth screens
# Covers: todo.md Phase 2
# ═══════════════════════════════════════════════════

```
@todo.md @lib/constants/app_colors.dart @lib/constants/app_text_styles.dart

Complete Phase 2 of HomeSec. UI only — zero Firebase. Use mock data only.
Reference the Figma design: dark navy card on light blue-grey bg, teal accents, Poppins.

## AGENT 1 TASK — Common Widgets (run in parallel)

### lib/widgets/common/homesec_logo.dart
Custom painter or ClipPath shield shape:
- Outer shield: teal (#00C9B1) outline, light fill
- Inner: dark navy aperture/lens shape (6-blade camera shutter design)
- Accepts: size (double), animated (bool)
- When animated=true: ScaleTransition + FadeTransition, 800ms, Curves.easeOutBack
- Usage: HomesecLogo(size: 120, animated: true)

### lib/widgets/common/app_button.dart
3 variants via enum AppButtonVariant { primary, secondary, danger, success }
- primary: bg=#0D1B2A, text=white
- secondary: bg=transparent, border=#0D1B2A, text=#0D1B2A
- danger: bg=#E53935, text=white
- success: bg=#00C853, text=white
Properties: label, onPressed, isLoading (bool), isFullWidth (bool)
Loading state: CircularProgressIndicator.adaptive() replaces label
Disabled: opacity 0.5

### lib/widgets/common/app_text_field.dart
Properties: label, controller, validator, isPassword, trailingIcon, keyboardType
- Rounded 8px, filled light grey
- Teal focused border 2px
- Password: eye IconButton suffix toggles obscureText
- Shows red border + error text on validation failure

### lib/widgets/common/secure_mode_toggle.dart
A persistent bottom row widget:
- Dark navy container (#0D1B2A), height 56px, full width
- Left: shield icon (teal) + "SECURE MODE" text (white, Poppins 13px bold)
- Right: CupertinoSwitch, green active / grey inactive
- Accepts: isActive (bool), onToggle (VoidCallback)

## AGENT 2 TASK — Auth Screens (run in parallel)

### lib/screens/splash/splash_screen.dart
- Scaffold bg: #E8F4F8
- Center column: HomesecLogo(size: 120, animated: true) + SizedBox(h:24)
  + Text('HOMESEC', style: AppTextStyles.h1.copyWith(color: AppColors.primaryDark))
  + Text('Smart Security', style: AppTextStyles.body1.copyWith(color: AppColors.accentTeal))
- initState: Future.delayed(2500ms) → Navigator.pushReplacementNamed('/welcome')
- No AppBar

### lib/screens/welcome/welcome_screen.dart
- Scaffold bg: #E8F4F8, no AppBar
- Center column with padding:
  - HomesecLogo(size: 140)
  - SizedBox(h: 32)
  - Text('WELCOME!', style: AppTextStyles.h1)
  - SizedBox(h: 16)
  - Text(tagline, style: AppTextStyles.body1.copyWith(color: AppColors.textSecondary),
    textAlign: center, maxLines: 5)
  - SizedBox(h: 48)
  - AppButton(label: 'Log In', variant: primary, isFullWidth: true,
    onPressed: () => Navigator.pushNamed(ctx, '/login'))

### lib/screens/auth/login_screen.dart
Layout: Stack — light bg at top with logo, dark card sliding up from bottom.

Top section (above card):
- HomesecLogo(size: 80) + 'HOMESEC' + 'Smart Security' in teal

Dark card (Container, bg: #152336, borderRadius: top 24px, padding: 32px):
- Text('Login', style: h2, color: white)
- SizedBox(h: 24)
- AppTextField(label: 'Email', controller: emailCtrl, trailingIcon: Icons.email_outlined)
- SizedBox(h: 12)
- AppTextField(label: 'Password', controller: passCtrl, isPassword: true)
- Align(right): TextButton 'Forgot Password?' teal → '/forgot-password'
- SizedBox(h: 20)
- AppButton(label: 'Login', onPressed: _onLogin, isLoading: _isLoading, isFullWidth: true)
- SizedBox(h: 16)
- Center: RichText "Don't have an account yet? Create an account" (teal link → '/signup')
- Divider with "Or Sign Up Using" text
- Center: CircleAvatar Google button (white bg, Google G icon via Image.asset or flutter_svg)

_onLogin(): validate form → set isLoading=true → Future.delayed(1s) →
  Navigator.pushReplacementNamed('/home') — NO real auth yet

### lib/screens/auth/signup_screen.dart
Full dark navy screen (#0D1B2A):
- AppBar: transparent, leading: TextButton('← Back to login', teal)
- Body padding 24px:
  - Text('Sign Up', style: h1, color: white)
  - SizedBox(h: 32)
  - AppTextField(label: 'Email', light variant on dark bg)
  - SizedBox(h: 12)
  - AppTextField(label: 'Password', isPassword: true)
  - SizedBox(h: 12)
  - AppTextField(label: 'Confirm Password', isPassword: true)
  - SizedBox(h: 32)
  - AppButton(label: 'Sign Up', isFullWidth: true, onPressed: _onSignup)

_onSignup(): validate (email format, pw ≥8, pw match) → show loading
  → Future.delayed(1s) → Navigator.pushReplacementNamed('/home')

Validation errors shown as red text below each field.

### lib/screens/auth/forgot_password_screen.dart
Clean minimal: AppBar('Forgot Password'), email field, 'Send Reset Link' button.
After tap: show success Container with checkmark + 'Reset email sent!' message.

All screens: use GlobalKey<FormState> for form validation.
All loading states: wrap button in StatefulWidget with bool _isLoading.

Output all files completely.
```

---

---

# ═══════════════════════════════════════════════════
# PROMPT 3 — APP SHELL & HOME PAGE
# Mode: PLANNING
# Manager View: Agent 1 = main_shell | Agent 2 = home + camera screens
# Covers: todo.md Phases 3 & 4
# ═══════════════════════════════════════════════════

```
@todo.md @lib/constants/mock_data.dart @lib/widgets/common/secure_mode_toggle.dart

Complete Phases 3 and 4 of HomeSec. UI only. No Firebase. All data from MockData.

## AGENT 1 — main_shell.dart

### lib/screens/home/main_shell.dart
StatefulWidget with int _currentIndex = 0

AppBar (shared):
- bg: #0D1B2A
- leading: CircleAvatar(radius:16, bg:#00C9B1, child: Icon(person, white, size:16))
  + SizedBox(w:8) + RichText("Hello, " + bold(MockData.mockUserName), white)
- actions: [IconButton(Icons.menu, white)]

BottomNavigationBar:
- type: fixed, bg: #0D1B2A
- selectedItemColor: #00C9B1, unselectedItemColor: #8A9BB0
- items:
  - BottomNavigationBarItem(icon: Icon(home), label: 'Home')
  - BottomNavigationBarItem(
      icon: Stack(children:[Icon(person), if mockIsAdmin: Positioned red dot]),
      label: 'Registered')
  - BottomNavigationBarItem(
      icon: Stack(children:[Icon(notifications),
        Positioned(right:0,top:0: Container(8px red circle, '2' text))]),
      label: 'Events')
  - BottomNavigationBarItem(icon: CircleAvatar small, label: 'Me')

Body: IndexedStack with 4 children:
  0: HomeScreen()
  1: MockData.mockUserRole=='admin' ? RegisteredFacesScreen() : NotificationsScreen()
  2: NotificationsScreen()
  3: ProfileScreen()

## AGENT 2 — Home & Camera Screens

### lib/screens/home/home_screen.dart
StatefulWidget, bool _isSecureMode = MockData.mockSecureMode

Full layout (both modes share the same scaffold):

AnimatedContainer (400ms, Curves.easeInOut):
- bg: _isSecureMode ? #0D1B2A : #E8F4F8

Column children:
1. Padding(16): Row('Face Registration' text + if admin: IconButton(Icons.add, teal))
2. CameraCardWidget(isSecureMode: _isSecureMode)
3. Spacer()
4. SecureModeToggle(isActive: _isSecureMode, onToggle: () => setState toggles + SnackBar)

When secureMode=true: all text becomes white, card takes dark styling.

### lib/widgets/home/camera_card_widget.dart
StatelessWidget, accepts isSecureMode bool.

Card (bg: #152336 always, radius: 16, margin: 16):
  Column:
  - Row: Text('Alarm Cam', white, body1) + Spacer + TextButton('View the devices ›', teal)
  - SizedBox(h:8)
  - Container(h:160, bg:#2A3F54, radius:12):
      Center: Icon(play_circle, white, size:48)  ← placeholder for real stream
  - SizedBox(h:12)
  - Row (evenly spaced), each item: Column(Icon + Text):
    - 👁 Icon(visibility) + Text('View') → onTap: Navigator.pushNamed('/camera')
    - 📷 Icon(camera_alt) + Text('Snapshot') → onTap: Navigator.pushNamed('/snapshots')
    - ⚙ Icon(settings) + Text('Settings') → onTap: Navigator.pushNamed('/profile-settings')
  Text color: white always (card is always dark)

### lib/screens/camera/camera_view_screen.dart
Dark full-screen. Scaffold bg: black.

AppBar: bg #0D1B2A, title 'Security Camera', leading back arrow (white).

Body Column:
- Row: 
  - AnimatedContainer red dot (blink via Timer.periodic) + Text(' Live  ', red, 13px bold)
  - Spacer
  - StreamBuilder<String> updating DateTime.now() every second → Text timestamp
  - SizedBox(w:8)
  - IconButton(Icons.volume_up / volume_off toggle, white)
- Expanded: Container(bg:#1A1A2E):
    Stack:
    - Center: Text('Camera stream will appear here', textSecondary)
      (future: replace with Image.network(streamUrl))
    - Positioned top-right: potential overlay widgets
- Container(h:56, bg:#0D1B2A):
    Text('SECURE MODE', white, 13px) + Icon(shield, teal)
- Container(h:72, bg:#111):
    Row(mainAxis:spaceEvenly): 4 IconButtons white:
    - Icons.fit_screen (Fullscreen)
    - Icons.camera_alt (Snapshot → show SnackBar 'Snapshot saved')
    - Icons.notifications_active (Alert → show SnackBar 'Alert triggered')
    - Icons.fiber_manual_record (Record → toggle red tint)

### lib/screens/camera/warning_screen.dart
Accepts EventModel-like data via route arguments (use Map<String,dynamic> for now).
Get: final args = ModalRoute.of(context)!.settings.arguments as Map<String,dynamic>?

Scaffold bg: white.
Body Column:
- SizedBox(h:40)
- Text('Warning!', style: h1, color: #E53935, textAlign: center)
- SizedBox(h:24)
- Padding(horizontal:24): Card(radius:16, elevation:2):
    Column(padding:20):
    - Text('Unknown Face Detected', style: h3, color: #E53935)
    - SizedBox(h:8)
    - Text(args?['time'] ?? MockData.mockLastSeen, style: body2, color: textSecondary)
    - SizedBox(h:16)
    - Container(h:200, bg:#E0E0E0, radius:12): Center(Icon(image, grey, 48))
      ← placeholder snapshot image
- Spacer()
- Container(h:56, bg:#0D1B2A): Row: Icon(shield,teal) + Text('SECURE MODE',white)
- Padding(16): Row(children:[
    Expanded: AppButton(label:'Notice', variant:primary, onPressed: pop),
    SizedBox(w:12),
    Expanded: AppButton(label:'Continue', variant:danger,
      onPressed: () => Navigator.pushNamed('/camera'))
  ])
  
Add to router.dart: '/warning' route passes args through.

Output all files completely.
```

---

---

# ═══════════════════════════════════════════════════
# PROMPT 4 — ALL REMAINING UI SCREENS
# Mode: PLANNING → use Manager View with 3 parallel agents
# Manager View:
#   Agent 1 = Profile section (5.1–5.7)
#   Agent 2 = Admin section (5.8–5.10)
#   Agent 3 = Notifications + shared widgets (5.11–5.15)
# Covers: todo.md Phase 5
# ═══════════════════════════════════════════════════

```
@todo.md @lib/constants/mock_data.dart @lib/constants/app_colors.dart

Complete Phase 5 of HomeSec. UI only. All screens use MockData.
Use Manager View — run 3 agents in parallel as described above.

## ══ AGENT 1 — PROFILE SECTION ══

### lib/screens/profile/profile_screen.dart
No AppBar (shell provides it). Body:
- Container(bg:#0D1B2A, padding:24, width:double.infinity):
    Row: CircleAvatar(radius:28, mockAvatarUrl) + SizedBox(w:12)
      + Column: Text(mockUserName, white, h3) + SizedBox(h:4) + Text('Admin', teal, body2)
      + Spacer + Icon(chevron_right, white)
  → onTap: Navigator.pushNamed('/profile-settings')
- SizedBox(h:16)
- Padding(horizontal:16): Container(bg:white, radius:16, padding:8):
    Column of 4 ListTiles (each with divider):
    1. leading: CircleAvatar(bg:green[100], Icon(message, green))
       title: 'Message Center' → '/message-center'
    2. leading: CircleAvatar(bg:red[100], Icon(videocam, red))
       title: 'Recordings' → '/recordings'
    3. leading: CircleAvatar(bg:blue[100], Icon(camera_alt, blue))
       title: 'Snapshots' → '/snapshots'
    4. leading: CircleAvatar(bg:blue[100], Icon(help_outline, blue))
       title: 'Help Center' → '/help-center'
    Each has trailing: Icon(chevron_right, textSecondary)

### lib/screens/profile/recordings_screen.dart
AppBar: back arrow + 'Back to Home' (dark navy)
Body:
- SizedBox(h:16)
- Text('Recordings', style:h2, padding:horizontal 16)
- SizedBox(h:8)
- Text('07 January', style:caption italic teal, padding:horizontal 16)
- SizedBox(h:8)
- ListView of MockData.mockRecordings → RecordingTile widget:
    Card(radius:12, margin:8 horizontal):
      Row(padding:12):
      - Container(50x50, bg:#1A1A2E, radius:8):
          Icon(play_circle, white, 28)
      - SizedBox(w:12)
      - Expanded: Column(crossAxisAlignment:start):
          Text(title, body1 bold) + Text(description, body2 textSecondary)
          + Text(time, caption textSecondary)
      - if isNew: Container(8x8, circle, red)
- Shimmer loading state (3 tiles) — controlled by bool _isLoading=false initially
- EmptyStateWidget if mockRecordings.isEmpty

### lib/screens/profile/snapshots_screen.dart
Same structure as recordings but:
- Title: 'Recordings' (matches Figma design label)
- Tiles show: Image icon + 'Photo 1' title (no play button)
- Tap tile: show full screen image viewer (Container with cached image or grey placeholder)

### lib/screens/profile/profile_settings_screen.dart
AppBar: '← Back to Home' as title or leading text button.
Body ListView:
- SizedBox(h:16)
- _SettingsRow('Profile Photo',
    trailing: CircleAvatar(radius:18, mockAvatarUrl) + Icon(chevron_right),
    onTap: () => showModalBottomSheet for image picker (UI only))
- Divider()
- _SettingsRow('Name', trailing: Text(mockUserName, textSecondary) + Icon(chevron_right),
    onTap: () => _showEditNameDialog(ctx))
- Divider()
- _SettingsRow('Email', trailing: Text(mockUserEmail, textSecondary), onTap: null)
- Divider()
- _SettingsRow('Change Password', trailing: Icon(chevron_right),
    onTap: () => Navigator.pushNamed('/change-password'))

_SettingsRow: Padding(vertical:4) Container(bg:white, radius:12, padding:16):
  Row: Text(label, body1) + Spacer + trailing widget

_showEditNameDialog: AlertDialog with TextField + Cancel/Save buttons.

### lib/screens/profile/change_password_screen.dart
AppBar: 'Change Password'
3 AppTextFields: Current Password, New Password, Confirm Password (all isPassword:true)
AppButton: 'Update Password' (validates fields match, shows SnackBar on mock success)

### lib/screens/profile/message_center_screen.dart
AppBar: 'Message Center'
ListView of MockData.mockMessages:
  ListTile: leading Icon(email), title (bold if unread), subtitle body preview
  → tap: expand into AlertDialog with full body text, mark read

### lib/screens/profile/help_center_screen.dart
AppBar: 'Help Center'
Column:
- Text('Frequently Asked Questions', h3, padding:16)
- List of ExpansionTile items:
  'How does face recognition work?'
  'How do I register a new face?'
  'What happens when an unknown face is detected?'
  'How do I enable Secure Mode?'
  'Can I add multiple devices?'
  Each with a 2-sentence answer.
- SizedBox(h:32)
- AppButton(label:'Contact Support', variant:secondary, isFullWidth:true,
    onPressed: () => showDialog 'Send email to: support@homesec.app')

## ══ AGENT 2 — ADMIN SECTION ══

### lib/widgets/admin/face_list_tile.dart
Accepts: name, role, avatarUrl, registeredAt, onDelete (admin only).
Card(radius:12, margin: horizontal 16, vertical 4):
  ListTile:
    leading: CircleAvatar(radius:24, CachedNetworkImage or default person icon)
    title: Text(name, body1 bold)
    subtitle: Column: Text(role, body2 teal) + Text('Registered at $registeredAt', caption)
    trailing: IconButton(Icons.delete_outline, danger red,
      onPressed: () → showDialog confirm delete → onDelete())

### lib/screens/admin/registered_faces_screen.dart
AppBar: dark navy, 'Back to Home' leading text.
Body:
- Padding: Text('Registered Face', h2)
- Text('07 January', caption italic teal)
- ListView.builder of MockData.mockFaces → FaceListTile
- Empty state: EmptyStateWidget(message:'No faces registered', ctaLabel:'Register a face',
    onCta: () → '/face-registration')
- FAB or AppBar trailing: IconButton(Icons.add) → '/face-registration'
- Pull-to-refresh: RefreshIndicator (mock: Future.delayed 1s)

### lib/screens/admin/face_registration_screen.dart
AppBar: light bg, '← Face Registration'.
Body:
- Expanded black container (camera preview area):
    Stack:
    - Container(color:black) — full area
    - Center: Container(200x200, border: 2px teal dashed rounded rect)
        ← detection overlay box
    - Positioned(bottom:40): Center: Column:
        - AnimatedOpacity blinking: Text('Detecting Face...', white, 14px)
        - SizedBox(h:8)
        - CircularProgressIndicator(color:teal, strokeWidth:2)

  NOTE: initialize camera package CameraController in initState if permission granted.
  Use google_mlkit_face_detection to detect faces from camera stream.
  When face detected (or after mock 3s delay for UI): show green border + navigate to form.

Overlay box animation: animate between dashed grey and solid teal using AnimationController.

On face detected: Navigator.pushNamed('/face-registration-form',
  arguments: {'capturedImagePath': 'mock_path'})

### lib/screens/admin/face_registration_form_screen.dart
AppBar: '← Face Registration Form'
Body scroll:
- Text('Your Details', h3, padding:16)
- SizedBox(h:16)
- AppTextField(label:'Name', controller:nameCtrl)
- SizedBox(h:12)
- Row: Expanded(AppTextField('Birthday', trailingIcon:Icons.calendar_today,
    onTap: showDatePicker)) + SizedBox(w:12)
  + SizedBox(w:80, child: AppTextField('Age', controller:ageCtrl, readOnly:true))
- SizedBox(h:12)
- _DropdownField('Sex', ['Male','Female','Other'])
- SizedBox(h:12)
- _DropdownField('Role', ['Admin','Resident','Guest','Staff'])
- SizedBox(h:32)
- Row: Expanded(AppButton('Cancel', danger, onPressed:pop))
  + SizedBox(w:12) + Expanded(AppButton('Confirm', success, onPressed:_onConfirm))

Age auto-calculates from selected birthday.
_onConfirm: validate all fields → show loading overlay → Future.delayed(1.5s)
  → SnackBar 'Face Registered Successfully!' → Navigator.popUntil('/home')

## ══ AGENT 3 — NOTIFICATIONS + SHARED WIDGETS ══

### lib/screens/notifications/notifications_screen.dart
AppBar: dark navy, 'Hello, Bean', hamburger.
'← Back to Home' TextButton below AppBar.

Body:
- Padding: Text('Alert', h2) + Text('07 January', caption italic teal)
- ListView.builder of MockData.mockEvents:

  For type=='recognized':
    Card(radius:12, margin:8 horizontal):
      ListTile(contentPadding:12):
        leading: CircleAvatar(bg:teal[50], Icon(person, teal))
        title: Text('Face Recognized', body1 bold)
        subtitle: RichText: bold(name) + ' has been detected on the camera.'
        trailing: Text(time, caption textSecondary)

  For type=='unknown':
    Card(radius:12, margin:8 horizontal, color: red[50]):
      ListTile(contentPadding:12):
        leading: CircleAvatar(bg:red[100], Icon(person_off, red))
        title: Text('Unregistered Face Detected', body1 bold, color:danger)
        subtitle: Text('Unknown Person has been detected on the camera.')
        trailing: Column: Text(time, caption) + Icon(error, red, 20)
    → onTap: Navigator.pushNamed('/warning', arguments: event map)

- AppBar trailing: TextButton('Mark all read')
- Empty state: EmptyStateWidget(message:'No alerts yet', icon:notifications_none)
- Shimmer: 4 shimmer tiles when _isLoading=true

### lib/widgets/shared/shimmer_list_tile.dart
Shimmer.fromColors(baseColor:grey[300], highlightColor:grey[100]):
  ListTile:
    leading: Container(40x40, circle, grey)
    title: Container(h:12, w:160, radius:4, grey)
    subtitle: Container(h:10, w:120, radius:4, grey)
    trailing: Container(h:10, w:40, radius:4, grey)

### lib/widgets/shared/empty_state_widget.dart
Accepts: message (String), icon (IconData, default: inbox), ctaLabel (String?), onCta
Center column:
  Icon(icon, textSecondary, 64)
  SizedBox(h:16)
  Text(message, body1, textSecondary, textAlign:center)
  if ctaLabel!=null: SizedBox(h:24) + AppButton(ctaLabel, secondary, onCta)

Output all files completely. Each agent outputs its section independently.
```

---

---

# ═══════════════════════════════════════════════════
# PROMPT 5 — FIREBASE SETUP & MODELS
# Mode: PLANNING
# ONLY start after Gate 1 passes (all UI verified)
# Covers: todo.md Phase 6
# ═══════════════════════════════════════════════════

```
@todo.md @lib/constants/mock_data.dart

Gate 1 has passed. All UI screens verified. Now starting Track B — Firebase.
Complete Phase 6. Do NOT touch any screen files yet — models and config only.

## TASKS

### 1. pubspec.yaml — add Firebase packages
Add to existing dependencies (keep all UI packages):
  firebase_core: ^3.x
  firebase_auth: ^5.x
  cloud_firestore: ^5.x
  firebase_storage: ^12.x
  firebase_messaging: ^15.x
  firebase_database: ^11.x
  google_sign_in: ^6.x
  provider: ^6.x
  flutter_local_notifications: ^17.x

### 2. main.dart update
Add: await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform)
Wrap with MultiProvider (stub providers for now — will implement in Phase 7).

### 3. All model files — COMPLETE implementation
Each model: immutable class, all fields final, fromJson factory, toJson method, copyWith.

**lib/models/user_model.dart**
Fields: uid, name, email, role ('admin'|'user'), photoUrl, fcmToken, createdAt (DateTime)
fromJson: parse createdAt from Timestamp
toJson: convert createdAt to Timestamp

**lib/models/face_model.dart**
Fields: faceId, name, birthday (DateTime), age (int), sex, role, imageUrl, encodingRef,
        registeredAt (DateTime), registeredBy (uid string)
Auto-compute age from birthday in factory.

**lib/models/event_model.dart**
Fields: eventId, type ('recognized'|'unknown'), faceId (String?), faceName (String?),
        snapshotUrl (String?), timestamp (DateTime), deviceId, read (bool)

**lib/models/recording_model.dart**
Fields: recordingId, uid, videoUrl, thumbnailUrl, description, createdAt, durationSeconds (int)

**lib/models/snapshot_model.dart**
Fields: snapshotId, uid, imageUrl, createdAt (DateTime), eventId (String?)

**lib/models/device_model.dart**
Fields: deviceId, secureMode (bool), visitorMode (bool), lightState (bool),
        alarmState (bool), lastSeen (DateTime), ipAddress (String?)
fromJson: parse lastSeen from ISO string or int timestamp

### 4. Firestore security rules (firestore.rules)
Write complete rules — reference todo.md Rules section.

### 5. Storage rules (storage.rules)
```
rules_version = '2';
service firebase.storage {
  match /b/{bucket}/o {
    match /faces/{faceId}/{allPaths=**} {
      allow read: if request.auth != null;
      allow write: if request.auth != null &&
        firestore.get(/databases/(default)/documents/users/$(request.auth.uid)).data.role == 'admin';
    }
    match /snapshots/{allPaths=**} {
      allow read, write: if request.auth != null;
    }
    match /profiles/{uid}/{allPaths=**} {
      allow read: if request.auth != null;
      allow write: if request.auth.uid == uid;
    }
    match /recordings/{uid}/{allPaths=**} {
      allow read, write: if request.auth.uid == uid;
    }
  }
}
```

Output all files completely.
```

---

---

# ═══════════════════════════════════════════════════
# PROMPT 6 — SERVICES & STATE MANAGEMENT
# Mode: PLANNING
# Covers: todo.md Phase 7
# ═══════════════════════════════════════════════════

```
@todo.md @lib/models/

Complete Phase 7 — all service classes and Provider state management.
Output each file completely. No screen changes yet.

## SERVICE FILES

### lib/services/auth_service.dart
```dart
class AuthService {
  final _auth = FirebaseAuth.instance;
  final _firestore = FirebaseFirestore.instance;

  Stream<User?> get authStateChanges => _auth.authStateChanges();

  Future<UserCredential> signInWithEmail(String email, String password) async {
    return await _auth.signInWithEmailAndPassword(email: email, password: password);
  }

  Future<UserCredential> signUpWithEmail(String email, String password) async {
    final cred = await _auth.createUserWithEmailAndPassword(email: email, password: password);
    await _createUserDoc(cred.user!);
    return cred;
  }

  Future<UserCredential> signInWithGoogle() async {
    final googleUser = await GoogleSignIn().signIn();
    final googleAuth = await googleUser!.authentication;
    final credential = GoogleAuthProvider.credential(
      accessToken: googleAuth.accessToken,
      idToken: googleAuth.idToken,
    );
    final cred = await _auth.signInWithCredential(credential);
    if (cred.additionalUserInfo?.isNewUser ?? false) {
      await _createUserDoc(cred.user!);
    }
    return cred;
  }

  Future<void> sendPasswordReset(String email) async {
    await _auth.sendPasswordResetEmail(email: email);
  }

  Future<void> signOut() async {
    await GoogleSignIn().signOut();
    await _auth.signOut();
  }

  Future<String> getUserRole(String uid) async {
    final doc = await _firestore.collection('users').doc(uid).get();
    return doc.data()?['role'] ?? 'user';
  }

  Future<void> _createUserDoc(User user) async {
    final doc = _firestore.collection('users').doc(user.uid);
    final exists = await doc.get();
    if (!exists.exists) {
      await doc.set(UserModel(
        uid: user.uid, name: user.displayName ?? 'User',
        email: user.email ?? '', role: 'user',
        photoUrl: user.photoURL, fcmToken: null, createdAt: DateTime.now(),
      ).toJson());
    }
  }
}
```

### lib/services/firestore_service.dart
Complete all methods:
- Future<UserModel?> getUser(uid)
- Future updateUser(uid, Map<String,dynamic> data)
- Stream<List<FaceModel>> getFacesStream()
- Future addFace(FaceModel face)
- Future deleteFace(String faceId)
- Stream<List<EventModel>> getEventsStream({int limit=50})
- Future markEventRead(String eventId)
- Future markAllEventsRead()
- Stream<List<RecordingModel>> getRecordingsStream(String uid)
- Future addRecording(RecordingModel)
- Stream<List<SnapshotModel>> getSnapshotsStream(String uid)
- Future addSnapshot(SnapshotModel)
- Stream<List<Map<String,dynamic>>> getMessagesStream()

### lib/services/storage_service.dart
Complete methods using FirebaseStorage:
- Future<String> uploadFaceImage(File image, String faceId)
  → path: 'faces/$faceId/face.jpg'
- Future<String> uploadSnapshot(File image, String eventId)
  → path: 'snapshots/$eventId.jpg'
- Future<String> uploadProfilePhoto(File image, String uid)
  → path: 'profiles/$uid/avatar.jpg'
All return download URL strings.

### lib/services/realtime_db_service.dart
const devicePath = 'devices/homesec_device_01';
- Stream<DeviceModel> getDeviceStream()
- Future setSecureMode(bool value)
- Future setLightState(bool value)
- Future setAlarmState(bool value)
- Future updateLastSeen()

### lib/services/fcm_service.dart
- Future initialize(String uid)
  → requestPermission, getToken, saveToken to Firestore, setup handlers
- Future saveToken(String uid, String token)
- void _handleMessage(RemoteMessage msg) → route based on data['type']
- Setup: FirebaseMessaging.onMessage (show local notification)
  FirebaseMessaging.onMessageOpenedApp (deep-link)
  FirebaseMessaging.instance.getInitialMessage (cold-start)

Android notification channel:
  id: 'homesec_alerts', name: 'Security Alerts', importance: max, showBadge: true

## PROVIDER FILES

### lib/providers/auth_provider.dart
ChangeNotifier:
  UserModel? currentUser, bool isAdmin, bool isLoading, String? error
  
  init(): listen to authService.authStateChanges → on user: loadUserData
  loadUserData(User user): fetch UserModel from Firestore, set isAdmin, save to state
  login(email, pass): try/catch → map FirebaseAuthException to readable messages
  signup(email, pass): same pattern
  loginWithGoogle(): same
  logout(): authService.signOut() + clear state
  resetPassword(email): authService.sendPasswordReset(email)

### lib/providers/device_provider.dart
ChangeNotifier, depends on AuthProvider:
  DeviceModel? device, bool isLoading, StreamSubscription? _sub
  
  init(): _sub = realtimeDbService.getDeviceStream().listen(update state)
  toggleSecureMode(): setSecureMode(!device?.secureMode)
  toggleLight(): setLightState(!device?.lightState)
  triggerAlarm(): setAlarmState(true)
  clearAlarm(): setAlarmState(false)
  dispose(): _sub?.cancel()

### lib/providers/face_provider.dart
ChangeNotifier:
  List<FaceModel> faces = [], bool isLoading, StreamSubscription? _sub
  init(): _sub = firestoreService.getFacesStream().listen(update)
  addFace(FaceModel): firestoreService.addFace(face) + refresh
  deleteFace(String id): firestoreService.deleteFace(id)

### lib/providers/event_provider.dart
ChangeNotifier:
  List<EventModel> events = [], int unreadCount, StreamSubscription? _sub
  init(): _sub = firestoreService.getEventsStream().listen(update)
  markRead(id): firestoreService.markEventRead(id)
  markAllRead(): firestoreService.markAllEventsRead()
  update on stream: recalculate unreadCount

### lib/providers/recording_provider.dart
ChangeNotifier:
  List<RecordingModel> recordings = [], List<SnapshotModel> snapshots = []
  init(uid): subscribe to both streams
  dispose: cancel both subscriptions

Wire MultiProvider in main.dart:
  ChangeNotifierProvider<AuthProvider>
  ChangeNotifierProxyProvider<AuthProvider, DeviceProvider>
  ChangeNotifierProxyProvider<AuthProvider, FaceProvider>
  ChangeNotifierProxyProvider<AuthProvider, EventProvider>
  ChangeNotifierProxyProvider<AuthProvider, RecordingProvider>

Output all files completely.
```

---

---

# ═══════════════════════════════════════════════════
# PROMPT 7 — WIRE FIREBASE INTO ALL SCREENS
# Mode: PLANNING → parallel agents per section
# Manager View:
#   Agent 1 = Auth screens
#   Agent 2 = Home + Device
#   Agent 3 = Admin + Notifications + Profile
# Covers: todo.md Phase 8
# ═══════════════════════════════════════════════════

```
@todo.md @lib/providers/ @lib/services/ @lib/models/ @lib/screens/

Complete Phase 8 — replace ALL mock data in every screen with real Firebase.
Three agents working in parallel. Reference existing screen files and update them.

## ── AGENT 1: Auth Screens ──

### main.dart
- Add auth state StreamBuilder wrapping MaterialApp
- On User logged in → route '/home', on null → route '/login'
- Call fcmService.initialize(uid) after login

### login_screen.dart — update _onLogin():
```dart
Future<void> _onLogin() async {
  if (!_formKey.currentState!.validate()) return;
  setState(() => _isLoading = true);
  try {
    await context.read<AuthProvider>().login(_emailCtrl.text.trim(), _passCtrl.text);
    if (mounted) Navigator.pushReplacementNamed(context, '/home');
  } catch (e) {
    if (mounted) ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(e.toString()), backgroundColor: AppColors.danger));
  } finally { if (mounted) setState(() => _isLoading = false); }
}
```
Same pattern for Google sign-in button.

### signup_screen.dart — update _onSignup()
Same pattern using AuthProvider.signup(). On success → '/home'.

### forgot_password_screen.dart — update _onSend()
Uses AuthProvider.resetPassword(). Show success state on complete.

### splash_screen.dart — update routing logic:
```dart
// In initState, after 2.5s delay:
final user = FirebaseAuth.instance.currentUser;
Navigator.pushReplacementNamed(context, user != null ? '/home' : '/welcome');
```

## ── AGENT 2: Home + Device screens ──

### home_screen.dart — replace mock toggle with:
```dart
Consumer<DeviceProvider>(builder: (ctx, deviceProv, _) {
  final isSecure = deviceProv.device?.secureMode ?? false;
  return AnimatedContainer(... color: isSecure ? AppColors.primaryDark : AppColors.background);
})
```
SecureModeToggle.onToggle: () => context.read<DeviceProvider>().toggleSecureMode()

### main_shell.dart — AppBar:
```dart
Consumer<AuthProvider>(builder: (ctx, auth, _) =>
  Text.rich(TextSpan(text:'Hello, ', children:[
    TextSpan(text: auth.currentUser?.name ?? '', style: bold)
  ])))
```
Events tab badge: Consumer<EventProvider> showing unreadCount.

### camera_view_screen.dart — update stream area:
```dart
Consumer<DeviceProvider>(builder: (ctx, device, _) {
  final url = 'http://${device.device?.ipAddress ?? ""}/stream';
  return device.device?.ipAddress != null
    ? Image.network(url, fit: BoxFit.cover, errorBuilder: (c,e,s) => offline placeholder)
    : Center(child: Text('Camera offline', style: body1 textSecondary));
})
```
Alert button: context.read<DeviceProvider>().triggerAlarm()

## ── AGENT 3: Admin, Notifications, Profile ──

### registered_faces_screen.dart:
```dart
Consumer<FaceProvider>(builder: (ctx, faceProv, _) {
  if (faceProv.isLoading) return ListView(children: List.generate(3, (_) => ShimmerListTile()));
  if (faceProv.faces.isEmpty) return EmptyStateWidget(...);
  return ListView.builder(itemCount: faceProv.faces.length,
    itemBuilder: (_, i) => FaceListTile(face: faceProv.faces[i],
      onDelete: () => faceProv.deleteFace(faceProv.faces[i].faceId)));
})
```

### face_registration_form_screen.dart — update _onConfirm():
```dart
// 1. Show loading overlay
// 2. Upload image to storage
final imageUrl = await StorageService().uploadFaceImage(File(imagePath), uuid);
// 3. Create FaceModel
final face = FaceModel(faceId: uuid, name: nameCtrl.text, ..., imageUrl: imageUrl);
// 4. Save to Firestore
await context.read<FaceProvider>().addFace(face);
// 5. Success
ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Face Registered!')));
Navigator.popUntil(context, NamedRoute.isFirst);
```

### notifications_screen.dart:
Consumer<EventProvider> streaming real events.
Tile types map EventModel.type to correct tile design.
Mark all read button: context.read<EventProvider>().markAllRead()

### profile_settings_screen.dart:
Profile photo tap: ImagePicker → upload via StorageService → updateUser in Firestore
  → authProvider.loadUserData() to refresh name/photo.

### recordings_screen.dart:
Consumer<RecordingProvider> — real recordings list.
Tap tile: Navigator push to VideoPlayerScreen with videoUrl.

### notifications_screen.dart — FCM deep-link handler:
In fcm_service.dart _handleMessage(): 
  if data['type']=='unknown': navigatorKey.currentState?.pushNamed('/warning', arguments: eventData)
  if data['type']=='recognized': navigatorKey.currentState?.pushNamed('/notifications')

Add global NavigatorKey to main.dart and pass to MaterialApp(navigatorKey:).

### role guard — router.dart update:
```dart
static Route<dynamic> generateRoute(RouteSettings settings) {
  // For admin routes: check authProvider role before pushing
  if (['/face-registration', '/registered-faces'].contains(settings.name)) {
    // If not admin: return route to home with SnackBar
  }
  // ... rest of routes
}
```

Output all modified/created files completely.
```

---

---

# ═══════════════════════════════════════════════════
# PROMPT 8 — CLOUD FUNCTIONS
# Mode: FAST MODE (focused, single file output)
# Covers: todo.md Phase 9
# ═══════════════════════════════════════════════════

```
@todo.md

Complete Phase 9 — Firebase Cloud Functions. TypeScript, Node.js 20.
Create functions/src/index.ts with all 5 functions complete.

Functions:
1. onUserCreated (Auth trigger) → create Firestore user doc with role:'user'
2. onNewEvent (Firestore onCreate /events/{eventId}):
   - type=='unknown': get all admin FCM tokens → send multicast FCM
     title:'⚠️ Security Alert', body:'Unknown face at {timestamp}', data:{type,eventId,snapshotUrl}
   - type=='recognized': get user FCM tokens → send
     title:'✅ Face Recognized', body:'{faceName} detected at {timestamp}'
3. onSecureModeChange (Realtime DB onWrite /devices/{deviceId}/secureMode):
   - write audit log to Firestore audit_log collection
4. cleanupOldEvents (scheduled pubsub, every day 3am UTC):
   - delete events older than 30 days
   - delete their snapshot files from Storage
5. onFaceAdded (Firestore onCreate /faces/{faceId}):
   - set face.encodingStatus = 'pending'
   - (placeholder for calling Python encoding service via HTTP)

Include: proper TypeScript types, error handling, admin SDK init, correct trigger syntax.
Include package.json with all required dependencies.
Deploy command at end of file as a comment.
```

---

---

# ═══════════════════════════════════════════════════
# PROMPT 9 — PYTHON FACE RECOGNITION SERVICE
# Mode: PLANNING
# ONLY start after Gate 2 passes
# Covers: todo.md Phase 10
# ═══════════════════════════════════════════════════

```
@todo.md

Gate 2 has passed. Firebase fully working. Now starting Track C.
Complete Phase 10 — Python face recognition service.
All files in python_service/ folder.

## requirements.txt
face_recognition==1.3.0
opencv-python==4.8.0.76
firebase-admin==6.4.0
requests==2.31.0
numpy==1.24.3
Pillow==10.0.0

## config.py
All constants:
ESP32_STREAM_URL, FIREBASE_CREDS_PATH, DATABASE_URL, STORAGE_BUCKET,
RECOGNITION_TOLERANCE=0.5, DEVICE_ID='homesec_device_01',
DEBOUNCE_SECONDS=60, FRAME_INTERVAL_SECONDS=2, ENCODING_RELOAD_MINUTES=5

## firebase_manager.py
- initialize_firebase() → loads service account
- load_face_encodings() → fetch all Firestore faces, for each:
    download imageUrl → face_recognition.face_encodings(image)[0]
    return Dict[faceId, {name, encoding, role}]
- save_event(type, face_id, face_name, snapshot_url, device_id)
    → writes to Firestore /events with all EventModel fields
- update_alarm_state(state: bool) → writes to Realtime DB
- send_fcm_notification(title, body, data) → uses FCM HTTP v1 API

## face_recognizer.py
class FaceRecognizer:
  __init__(known_encodings): stores encodings dict
  reload(new_encodings): updates encodings
  recognize_frame(frame: np.ndarray) → List[RecognitionResult]:
    - face_recognition.face_locations(frame, model='hog')
    - face_recognition.face_encodings(frame, locations)
    - for each encoding: compare_faces(known_list, encoding, tolerance)
    - return results with matched, face_id, face_name, confidence, bbox

## camera_stream.py
class CameraStream:
  __init__(url): opens cv2.VideoCapture(url)
  start(): background thread grabs frames into self._frame
  get_frame() → Optional[np.ndarray]: returns latest frame or None
  reconnect(): on connection drop, retry every 5s
  stop(): signal thread to stop

## snapshot_manager.py
save_snapshot(frame, event_id) → str (download URL):
  - cv2.imencode('.jpg', frame) → bytes
  - Firebase Storage upload to snapshots/{event_id}.jpg
  - return download URL

## main.py (complete recognition loop)
```python
import time, signal, logging
from config import *
from firebase_manager import initialize_firebase, load_face_encodings, save_event, update_alarm_state
from face_recognizer import FaceRecognizer
from camera_stream import CameraStream
from snapshot_manager import save_snapshot
from firebase_admin import db as rtdb

logging.basicConfig(level=logging.INFO, format='%(asctime)s %(levelname)s %(message)s')
logger = logging.getLogger('homesec')

_running = True
def _on_signal(sig, frame): global _running; _running = False
signal.signal(signal.SIGINT, _on_signal)
signal.signal(signal.SIGTERM, _on_signal)

def get_secure_mode() -> bool:
  ref = rtdb.reference(f'devices/{DEVICE_ID}/secureMode')
  return bool(ref.get())

def main():
  initialize_firebase()
  logger.info('Loaded Firebase.')

  encodings = load_face_encodings()
  logger.info(f'Loaded {len(encodings)} face encodings.')
  recognizer = FaceRecognizer(encodings)

  stream = CameraStream(ESP32_STREAM_URL)
  stream.start()
  logger.info(f'Camera stream started: {ESP32_STREAM_URL}')

  last_seen: dict = {}        # faceId → timestamp (debounce)
  last_encoding_reload = time.time()

  while _running:
    # Reload encodings periodically
    if time.time() - last_encoding_reload > ENCODING_RELOAD_MINUTES * 60:
      encodings = load_face_encodings()
      recognizer.reload(encodings)
      last_encoding_reload = time.time()
      logger.info(f'Reloaded {len(encodings)} encodings.')

    frame = stream.get_frame()
    if frame is None:
      time.sleep(1)
      continue

    results = recognizer.recognize_frame(frame)

    for result in results:
      now = time.time()
      if result.matched:
        fid = result.face_id
        if now - last_seen.get(fid, 0) > DEBOUNCE_SECONDS:
          last_seen[fid] = now
          save_event('recognized', fid, result.face_name, None, DEVICE_ID)
          logger.info(f'Recognized: {result.face_name}')
      else:
        import uuid
        event_id = str(uuid.uuid4())
        snapshot_url = save_snapshot(frame, event_id)
        save_event('unknown', None, None, snapshot_url, DEVICE_ID)
        if get_secure_mode():
          update_alarm_state(True)
          logger.warning('Unknown face! Alarm triggered.')
        else:
          logger.warning('Unknown face detected (Visitor Mode — alarm suppressed).')

    time.sleep(FRAME_INTERVAL_SECONDS)

  stream.stop()
  logger.info('HomeSec service stopped.')

if __name__ == '__main__':
  main()
```

Output all files completely.
```

---

---

# ═══════════════════════════════════════════════════
# PROMPT 10 — ARDUINO FIRMWARE (C/C++ · Arduino IDE)
# Language: C/C++ Arduino Programming Language
# IDE: Arduino IDE 2.x
# Board: AI-Thinker ESP32-CAM
# Mode: PLANNING
# ONLY start after Gate 3 passes
# Covers: todo.md Phases 11–12
# ═══════════════════════════════════════════════════

```
@todo.md

Gate 3 has passed. Python service fully working. Now starting Track D.

IMPORTANT LANGUAGE & IDE RULES FOR THIS PROMPT:
- Language: C/C++ Arduino programming language ONLY
- IDE: Arduino IDE 2.x (NOT PlatformIO, NOT VS Code)
- All code must compile cleanly in Arduino IDE with zero errors
- Use Arduino-style C++ only: no STL containers (std::vector etc.), no exceptions
- All libraries must be installable via Arduino IDE Library Manager
- File extensions: .ino for main sketch, .h for headers, .cpp for implementations
- The .ino file is the entry point — it MUST contain setup() and loop()
- Multiple .cpp/.h files are allowed and placed in the same sketch folder
- Use Arduino String class (not std::string)
- Use Serial.print() / Serial.println() for ALL debugging

Create ALL files in the arduino/homesec_firmware/ sketch folder.

═══════════════════════════════════════════════
FILE 1: arduino/homesec_firmware/config.h
═══════════════════════════════════════════════

Write the COMPLETE config.h file:

```cpp
#ifndef CONFIG_H
#define CONFIG_H

// ─── WiFi ────────────────────────────────────────
#define WIFI_SSID         "YourWiFiSSID"
#define WIFI_PASSWORD     "YourWiFiPassword"
#define WIFI_RETRY_COUNT  10
#define WIFI_RETRY_DELAY  500   // ms

// ─── Firebase Realtime Database ──────────────────
// Get these from: Firebase Console → Project Settings → Service Accounts
#define FIREBASE_HOST     "homesec-xxxxx-default-rtdb.firebaseio.com"
#define FIREBASE_AUTH     "your-database-secret-key"   // Legacy token

// ─── Device Identity ─────────────────────────────
#define DEVICE_ID         "homesec_device_01"
#define DEVICE_DB_PATH    "/devices/homesec_device_01"

// ─── GPIO Pin Definitions ────────────────────────
// AI-Thinker ESP32-CAM available GPIO (not used by camera):
#define PIN_SMART_LIGHT   12   // LED strip relay or MOSFET gate
#define PIN_ALARM_BUZZER  13   // Active buzzer positive terminal
// NOTE: GPIO 4 is the onboard flash LED (HIGH = on)
#define PIN_FLASH_LED     4

// ─── Timing ──────────────────────────────────────
#define FIREBASE_POLL_MS    500    // How often to check Firebase
#define HEARTBEAT_MS        30000  // How often to write lastSeen
#define BUZZER_BLINK_MS     500    // Alarm on/off interval

// ─── ESP32-CAM Camera Pins (AI-Thinker layout) ───
#define PWDN_GPIO_NUM     32
#define RESET_GPIO_NUM    -1
#define XCLK_GPIO_NUM     0
#define SIOD_GPIO_NUM     26
#define SIOC_GPIO_NUM     27
#define Y9_GPIO_NUM       35
#define Y8_GPIO_NUM       34
#define Y7_GPIO_NUM       39
#define Y6_GPIO_NUM       36
#define Y5_GPIO_NUM       21
#define Y4_GPIO_NUM       19
#define Y3_GPIO_NUM       18
#define Y2_GPIO_NUM       5
#define VSYNC_GPIO_NUM    25
#define HREF_GPIO_NUM     23
#define PCLK_GPIO_NUM     22
#define XCLK_FREQ_HZ      20000000  // 20 MHz

#endif // CONFIG_H
```

═══════════════════════════════════════════════
FILE 2: arduino/homesec_firmware/camera_setup.h
═══════════════════════════════════════════════

Write the COMPLETE camera_setup.h file:

```cpp
#ifndef CAMERA_SETUP_H
#define CAMERA_SETUP_H

#include "esp_camera.h"
#include "config.h"

// Returns true on success, false on failure
bool initCamera() {
  camera_config_t config;

  config.ledc_channel  = LEDC_CHANNEL_0;
  config.ledc_timer    = LEDC_TIMER_0;
  config.pin_d0        = Y2_GPIO_NUM;
  config.pin_d1        = Y3_GPIO_NUM;
  config.pin_d2        = Y4_GPIO_NUM;
  config.pin_d3        = Y5_GPIO_NUM;
  config.pin_d4        = Y6_GPIO_NUM;
  config.pin_d5        = Y7_GPIO_NUM;
  config.pin_d6        = Y8_GPIO_NUM;
  config.pin_d7        = Y9_GPIO_NUM;
  config.pin_xclk      = XCLK_GPIO_NUM;
  config.pin_pclk      = PCLK_GPIO_NUM;
  config.pin_vsync     = VSYNC_GPIO_NUM;
  config.pin_href      = HREF_GPIO_NUM;
  config.pin_sscb_sda  = SIOD_GPIO_NUM;
  config.pin_sscb_scl  = SIOC_GPIO_NUM;
  config.pin_pwdn      = PWDN_GPIO_NUM;
  config.pin_reset     = RESET_GPIO_NUM;
  config.xclk_freq_hz  = XCLK_FREQ_HZ;
  config.pixel_format  = PIXFORMAT_JPEG;

  // Use PSRAM if available for higher resolution
  if (psramFound()) {
    config.frame_size    = FRAMESIZE_VGA;   // 640x480
    config.jpeg_quality  = 10;              // 0=best, 63=worst
    config.fb_count      = 2;
    Serial.println("[CAM] PSRAM found — using VGA + 2 frame buffers");
  } else {
    config.frame_size    = FRAMESIZE_QVGA;  // 320x240 fallback
    config.jpeg_quality  = 12;
    config.fb_count      = 1;
    Serial.println("[CAM] No PSRAM — using QVGA + 1 frame buffer");
  }

  esp_err_t err = esp_camera_init(&config);
  if (err != ESP_OK) {
    Serial.printf("[CAM] Init failed: 0x%x\n", err);
    return false;
  }

  // Optional: adjust sensor settings
  sensor_t *s = esp_camera_sensor_get();
  s->set_brightness(s, 0);   // -2 to 2
  s->set_contrast(s, 0);     // -2 to 2
  s->set_saturation(s, 0);   // -2 to 2
  s->set_special_effect(s, 0); // 0=no effect
  s->set_whitebal(s, 1);     // enable white balance
  s->set_awb_gain(s, 1);
  s->set_wb_mode(s, 0);      // auto

  Serial.println("[CAM] Camera initialized OK");
  return true;
}

#endif // CAMERA_SETUP_H
```

═══════════════════════════════════════════════
FILE 3: arduino/homesec_firmware/wifi_manager.h
═══════════════════════════════════════════════

Write the COMPLETE wifi_manager.h file:

```cpp
#ifndef WIFI_MANAGER_H
#define WIFI_MANAGER_H

#include <WiFi.h>
#include "config.h"

// Connect to WiFi. Blocks until connected or retry limit reached.
// Returns true if connected.
bool connectWiFi() {
  Serial.print("[WiFi] Connecting to ");
  Serial.print(WIFI_SSID);

  WiFi.mode(WIFI_STA);
  WiFi.begin(WIFI_SSID, WIFI_PASSWORD);

  int retries = 0;
  while (WiFi.status() != WL_CONNECTED && retries < WIFI_RETRY_COUNT) {
    delay(WIFI_RETRY_DELAY);
    Serial.print(".");
    retries++;
  }

  if (WiFi.status() == WL_CONNECTED) {
    Serial.println();
    Serial.print("[WiFi] Connected! IP: ");
    Serial.println(WiFi.localIP());
    return true;
  }

  Serial.println();
  Serial.println("[WiFi] FAILED to connect. Check SSID/password.");
  return false;
}

// Call this in loop() to auto-reconnect if dropped
void maintainWiFi() {
  if (WiFi.status() != WL_CONNECTED) {
    Serial.println("[WiFi] Connection lost — reconnecting...");
    WiFi.disconnect();
    delay(1000);
    connectWiFi();
  }
}

// Returns current local IP as an Arduino String
String getLocalIP() {
  return WiFi.localIP().toString();
}

#endif // WIFI_MANAGER_H
```

═══════════════════════════════════════════════
FILE 4: arduino/homesec_firmware/firebase_manager.h
═══════════════════════════════════════════════

Write the COMPLETE firebase_manager.h file.
Uses FirebaseESP32 library by Mobizt (install via Library Manager).

```cpp
#ifndef FIREBASE_MANAGER_H
#define FIREBASE_MANAGER_H

#include <FirebaseESP32.h>
#include "config.h"

// Global Firebase objects — declared here, used in .ino
FirebaseData   fbdo;
FirebaseAuth   fbAuth;
FirebaseConfig fbConfig;

// State variables (updated from Firebase in pollFirebase())
bool g_secureMode  = false;
bool g_alarmState  = false;
bool g_lightState  = false;

// Initialise Firebase connection
void initFirebase() {
  fbConfig.host             = FIREBASE_HOST;
  fbConfig.signer.tokens.legacy_token = FIREBASE_AUTH;

  fbdo.setBSSLBufferSize(1024, 1024);  // SSL read/write buffer
  fbdo.setResponseSize(1024);

  Firebase.begin(&fbConfig, &fbAuth);
  Firebase.reconnectWiFi(true);

  Serial.println("[FB] Firebase initialized");
}

// Write device IP address to Firebase on startup
void registerDeviceIP(const String& ip) {
  String path = String(DEVICE_DB_PATH) + "/ipAddress";
  if (Firebase.setString(fbdo, path.c_str(), ip)) {
    Serial.print("[FB] IP registered: ");
    Serial.println(ip);
  } else {
    Serial.print("[FB] IP register failed: ");
    Serial.println(fbdo.errorReason());
  }
}

// Write lastSeen timestamp string (call every HEARTBEAT_MS)
void writeHeartbeat(const String& timestamp) {
  String path = String(DEVICE_DB_PATH) + "/lastSeen";
  if (!Firebase.setString(fbdo, path.c_str(), timestamp)) {
    Serial.print("[FB] Heartbeat failed: ");
    Serial.println(fbdo.errorReason());
  }
}

// Read all device state values from Firebase Realtime DB
// Updates g_secureMode, g_alarmState, g_lightState globals
void pollFirebase() {
  if (!Firebase.ready()) {
    Serial.println("[FB] Not ready — skipping poll");
    return;
  }

  // Read secureMode
  String pathSecure = String(DEVICE_DB_PATH) + "/secureMode";
  if (Firebase.getBool(fbdo, pathSecure.c_str())) {
    g_secureMode = fbdo.boolData();
  } else {
    Serial.print("[FB] secureMode read error: ");
    Serial.println(fbdo.errorReason());
  }

  // Read alarmState
  String pathAlarm = String(DEVICE_DB_PATH) + "/alarmState";
  if (Firebase.getBool(fbdo, pathAlarm.c_str())) {
    g_alarmState = fbdo.boolData();
  } else {
    Serial.print("[FB] alarmState read error: ");
    Serial.println(fbdo.errorReason());
  }

  // Read lightState
  String pathLight = String(DEVICE_DB_PATH) + "/lightState";
  if (Firebase.getBool(fbdo, pathLight.c_str())) {
    g_lightState = fbdo.boolData();
  } else {
    Serial.print("[FB] lightState read error: ");
    Serial.println(fbdo.errorReason());
  }
}

#endif // FIREBASE_MANAGER_H
```

═══════════════════════════════════════════════
FILE 5: arduino/homesec_firmware/alarm_controller.h
═══════════════════════════════════════════════

Write the COMPLETE alarm_controller.h file.
Non-blocking buzzer using millis() — never use delay() for buzzer.

```cpp
#ifndef ALARM_CONTROLLER_H
#define ALARM_CONTROLLER_H

#include <Arduino.h>
#include "config.h"

// Internal state for non-blocking buzzer blink
static unsigned long _lastBuzzerToggle = 0;
static bool          _buzzerPinState   = false;

// Call once in setup() after pinMode
void initAlarm() {
  digitalWrite(PIN_ALARM_BUZZER, LOW);
  digitalWrite(PIN_SMART_LIGHT, LOW);
  Serial.println("[ALARM] Alarm controller initialized");
}

// Call every loop() iteration.
// If alarmActive=true: blinks buzzer at BUZZER_BLINK_MS interval (non-blocking)
// If alarmActive=false: ensures buzzer is OFF
void updateAlarm(bool alarmActive) {
  if (alarmActive) {
    unsigned long now = millis();
    if (now - _lastBuzzerToggle >= BUZZER_BLINK_MS) {
      _lastBuzzerToggle = now;
      _buzzerPinState   = !_buzzerPinState;
      digitalWrite(PIN_ALARM_BUZZER, _buzzerPinState ? HIGH : LOW);
    }
  } else {
    // Alarm off — ensure pin is LOW and reset state
    if (_buzzerPinState) {
      _buzzerPinState = false;
      digitalWrite(PIN_ALARM_BUZZER, LOW);
    }
  }
}

// Set smart light GPIO
void updateLight(bool lightOn) {
  digitalWrite(PIN_SMART_LIGHT, lightOn ? HIGH : LOW);
}

#endif // ALARM_CONTROLLER_H
```

═══════════════════════════════════════════════
FILE 6: arduino/homesec_firmware/homesec_firmware.ino
═══════════════════════════════════════════════

Write the COMPLETE main .ino sketch file.
This is the Arduino IDE entry point — MUST contain setup() and loop().

```cpp
/*
 * HomeSec Firmware — Main Sketch
 * Board: AI-Thinker ESP32-CAM
 * Language: C/C++ (Arduino)
 * Arduino IDE: 2.x
 *
 * Required Libraries (install via Sketch → Include Library → Manage Libraries):
 *   1. "Firebase ESP32 Client" by Mobizt        v4.x
 *   2. "ArduinoJson"            by Benoit Blanchon v6.x
 *   (esp_camera is built-in with ESP32 board package)
 *
 * Board Setup in Arduino IDE:
 *   Tools → Board → ESP32 Arduino → AI Thinker ESP32-CAM
 *   Tools → Upload Speed → 115200
 *   Tools → Flash Frequency → 80MHz
 *   Tools → Flash Mode → QIO
 *   Tools → Partition Scheme → Huge APP (3MB No OTA / 1MB SPIFFS)
 *
 * Upload:
 *   Connect FTDI (3.3V): TX→RX, RX→TX, GND→GND, 3.3V→3.3V
 *   Short GPIO0 to GND to enter flash mode
 *   Click Upload. Remove GPIO0→GND jumper after upload.
 *   Press RST button.
 */

// ─── Includes ────────────────────────────────────
#include "config.h"
#include "camera_setup.h"
#include "wifi_manager.h"
#include "firebase_manager.h"
#include "alarm_controller.h"

// Camera HTTP stream server (declared in ESP32 Camera library)
void startCameraServer();

// ─── Timing Trackers ─────────────────────────────
static unsigned long _lastFirebasePoll  = 0;
static unsigned long _lastHeartbeat     = 0;
static unsigned long _lastDebugPrint    = 0;

// ─── setup() — runs once on power-on / reset ─────
void setup() {
  Serial.begin(115200);
  Serial.println();
  Serial.println("========================================");
  Serial.println("  HomeSec Firmware v1.0 — Booting...");
  Serial.println("========================================");

  // GPIO setup
  pinMode(PIN_SMART_LIGHT,  OUTPUT);
  pinMode(PIN_ALARM_BUZZER, OUTPUT);
  pinMode(PIN_FLASH_LED,    OUTPUT);
  digitalWrite(PIN_SMART_LIGHT,  LOW);
  digitalWrite(PIN_ALARM_BUZZER, LOW);
  digitalWrite(PIN_FLASH_LED,    LOW);
  Serial.println("[GPIO] Pins configured");

  // Camera init
  if (!initCamera()) {
    Serial.println("[FATAL] Camera init failed — restarting in 5s...");
    delay(5000);
    ESP.restart();
  }

  // WiFi connect
  if (!connectWiFi()) {
    Serial.println("[FATAL] WiFi failed — restarting in 5s...");
    delay(5000);
    ESP.restart();
  }

  // Firebase init
  initFirebase();

  // Register device IP in Firebase so Flutter app can stream from it
  registerDeviceIP(getLocalIP());

  // Start MJPEG HTTP stream server
  // Access stream at: http://<ESP32_IP>/stream
  // Access still capture at: http://<ESP32_IP>/capture
  startCameraServer();
  Serial.print("[HTTP] MJPEG stream server started at http://");
  Serial.println(getLocalIP());

  // Alarm controller init
  initAlarm();

  Serial.println("========================================");
  Serial.println("  HomeSec Ready!");
  Serial.println("========================================");
}

// ─── loop() — runs continuously ──────────────────
void loop() {
  unsigned long now = millis();

  // 1. Maintain WiFi connection (auto-reconnect if dropped)
  maintainWiFi();

  // 2. Poll Firebase every FIREBASE_POLL_MS
  if (now - _lastFirebasePoll >= FIREBASE_POLL_MS) {
    _lastFirebasePoll = now;
    pollFirebase();   // Updates g_secureMode, g_alarmState, g_lightState
  }

  // 3. Apply hardware state from Firebase values
  updateAlarm(g_alarmState);    // Non-blocking buzzer blink
  updateLight(g_lightState);    // Smart light relay/MOSFET

  // 4. Heartbeat — write lastSeen timestamp every HEARTBEAT_MS
  if (now - _lastHeartbeat >= HEARTBEAT_MS) {
    _lastHeartbeat = now;
    // Format: "YYYY-MM-DD HH:MM:SS" — using millis as simple counter
    // In production: use NTP time (NTPClient library)
    String ts = "uptime_ms:" + String(now);
    writeHeartbeat(ts);
    Serial.print("[HB] Heartbeat sent. Uptime: ");
    Serial.print(now / 1000);
    Serial.println("s");
  }

  // 5. Debug print every 5s (Serial Monitor)
  if (now - _lastDebugPrint >= 5000) {
    _lastDebugPrint = now;
    Serial.println("─── Status ──────────────────────────");
    Serial.print("  WiFi:       "); Serial.println(WiFi.status() == WL_CONNECTED ? "OK" : "DISCONNECTED");
    Serial.print("  IP:         "); Serial.println(getLocalIP());
    Serial.print("  SecureMode: "); Serial.println(g_secureMode ? "ON" : "OFF");
    Serial.print("  Alarm:      "); Serial.println(g_alarmState ? "ACTIVE" : "off");
    Serial.print("  Light:      "); Serial.println(g_lightState ? "ON" : "off");
    Serial.println("─────────────────────────────────────");
  }
}
```

═══════════════════════════════════════════════
FILE 7: arduino/README.md
═══════════════════════════════════════════════

Write the COMPLETE README.md for the Arduino sketch:

```markdown
# HomeSec Arduino Firmware

ESP32-CAM firmware written in C/C++ Arduino language.
Developed in Arduino IDE 2.x.

## Hardware Required
- AI-Thinker ESP32-CAM module
- FTDI USB-to-Serial adapter (3.3V logic — NOT 5V)
- Active buzzer (3.3V compatible)
- LED strip or relay module (for smart light)
- Jumper wires
- 5V 2A power supply (camera draws high current)

## Wiring Diagram

```
FTDI Adapter          ESP32-CAM
─────────────         ─────────────────────────
TX     ────────────►  RX  (GPIO 3 / U0RXD)
RX     ◄────────────  TX  (GPIO 1 / U0TXD)
GND    ────────────►  GND
3.3V   ────────────►  3.3V

[FLASH MODE ONLY — remove after upload]
                      GPIO0 ──► GND  (short to enter flash mode)

Buzzer                ESP32-CAM
─────────────         ──────────
+  ────────────────►  GPIO 13
-  ────────────────►  GND

LED Relay/MOSFET      ESP32-CAM
─────────────         ──────────
Signal ─────────────► GPIO 12
GND ────────────────► GND
```

## Arduino IDE Setup

### 1. Install ESP32 Board Package
File → Preferences → Additional boards manager URLs, add:
https://dl.espressif.com/dl/package_esp32_index.json

Tools → Board → Boards Manager → search "esp32" → Install "esp32 by Espressif Systems"

### 2. Select Board
Tools → Board → ESP32 Arduino → AI Thinker ESP32-CAM

### 3. Board Settings
| Setting | Value |
|---|---|
| Upload Speed | 115200 |
| CPU Frequency | 240MHz |
| Flash Frequency | 80MHz |
| Flash Mode | QIO |
| Flash Size | 4MB |
| Partition Scheme | Huge APP (3MB No OTA/1MB SPIFFS) |
| Core Debug Level | None |
| PSRAM | Enabled |

### 4. Install Required Libraries
Sketch → Include Library → Manage Libraries:

| Library Name | Author | Version |
|---|---|---|
| Firebase ESP32 Client | Mobizt | 4.x |
| ArduinoJson | Benoit Blanchon | 6.x |

NOTE: `esp_camera` is BUILT-IN with the ESP32 board package — do NOT install separately.

### 5. Configure Firmware
Open `config.h` and update:
- WIFI_SSID / WIFI_PASSWORD → your network
- FIREBASE_HOST → your Firebase Realtime DB URL
- FIREBASE_AUTH → your Firebase database secret key
  (Firebase Console → Project Settings → Service Accounts → Database secrets)

## Upload Steps

1. Connect FTDI adapter to ESP32-CAM (see wiring above)
2. SHORT GPIO0 to GND with a jumper wire (this enables flash mode)
3. Open Arduino IDE → select correct COM port (Tools → Port)
4. Click Upload (→)
5. Wait for "Connecting....___" then REMOVE the GPIO0→GND jumper
6. Upload completes — press RST button on ESP32-CAM
7. Open Serial Monitor (Tools → Serial Monitor, 115200 baud)
8. You should see the boot log and IP address printed

## Serial Monitor Debug Output
At 115200 baud you will see:
```
========================================
  HomeSec Firmware v1.0 — Booting...
========================================
[GPIO] Pins configured
[CAM] PSRAM found — using VGA + 2 frame buffers
[CAM] Camera initialized OK
[WiFi] Connecting to YourSSID..........
[WiFi] Connected! IP: 192.168.1.105
[FB] Firebase initialized
[FB] IP registered: 192.168.1.105
[HTTP] MJPEG stream server started at http://192.168.1.105
  HomeSec Ready!
─── Status ───────────────────────────
  WiFi:       OK
  IP:         192.168.1.105
  SecureMode: OFF
  Alarm:      off
  Light:      off
─────────────────────────────────────
```

## Testing the Stream
1. Note the IP address from Serial Monitor
2. Open browser: http://192.168.1.105/stream
3. You should see live MJPEG video
4. Paste the same URL into Flutter CameraViewScreen's Image.network() call

## Testing Firebase Control
1. Go to Firebase Console → Realtime Database
2. Navigate to /devices/homesec_device_01
3. Set alarmState: true → hear buzzer blink
4. Set lightState: true → LED turns on
5. Set alarmState: false → buzzer stops

## Troubleshooting
| Problem | Fix |
|---|---|
| "Camera init failed" | Check GPIO0 is NOT shorted to GND during normal run |
| WiFi fails | Double-check SSID/password in config.h, try 2.4GHz band |
| Firebase errors | Verify FIREBASE_HOST (no https://, no trailing slash) and AUTH token |
| Blank Serial Monitor | Confirm 115200 baud selected, press RST button |
| Upload fails | Re-short GPIO0→GND, try lower upload speed (115200) |
| Brown-out reset loop | Use 5V 2A supply — USB power is insufficient for camera |

## Common Mistakes in Arduino IDE
- Do NOT use `std::string` — use Arduino `String` class
- Do NOT use `std::vector` — use fixed-size arrays or dynamic allocation
- Do NOT call `delay()` in the buzzer code — use `millis()` (already handled)
- Do NOT add `#include "esp_camera.h"` to the .ino — it's in camera_setup.h
- The sketch folder name MUST match the .ino filename exactly
```

Output all 7 files completely with full C/C++ code.
All code must compile in Arduino IDE 2.x without modification
(other than filling in config.h credentials).
```

---

---

# ═══════════════════════════════════════════════════
# PROMPT 11 — POLISH & PRODUCTION
# Mode: FAST MODE (targeted improvements)
# Covers: todo.md Phase 13
# ═══════════════════════════════════════════════════

```
@todo.md

Final phase. App fully functional with Firebase and hardware.
Apply all production polish. Run flutter analyze before and after.

## TASKS

1. flutter_launcher_icons config in pubspec.yaml:
   flutter_launcher_icons:
     android: true / ios: true
     image_path: "assets/images/logo.png"
     adaptive_icon_background: "#0D1B2A"
     adaptive_icon_foreground: "assets/images/logo.png"

2. flutter_native_splash config:
   flutter_native_splash:
     color: "#E8F4F8"
     image: assets/images/logo.png

3. Global error handler (lib/utils/error_handler.dart):
   - FirebaseAuthException code → readable String map
   - FirebaseException → readable String
   - Generic: 'Something went wrong. Please try again.'
   Use in all providers: catch (e) { error = ErrorHandler.message(e); }

4. Offline detection (lib/widgets/common/offline_banner.dart):
   - StreamBuilder<ConnectivityResult> from connectivity_plus
   - AnimatedSlide banner from top: 'No internet connection' red bg
   - Auto-hide when reconnected

5. Performance:
   - Add KeepAlive to all IndexedStack children (AutomaticKeepAliveClientMixin)
   - Ensure ALL ListViews use ListView.builder (not ListView with children)
   - All network images: CachedNetworkImage with placeholder

6. Android release config (android/app/build.gradle):
   minSdkVersion 21
   targetSdkVersion 34
   versionCode 1
   versionName "1.0.0"
   Release signingConfig placeholder (with instructions comment)

7. Run: flutter analyze — fix all warnings and errors.

8. Project README.md:
   - Project overview with screenshot placeholders
   - Architecture diagram (ASCII: Flutter App ↔ Firebase ↔ Python Service ↔ Arduino)
   - Setup guide: Flutter, Firebase config, Python env, Arduino IDE
   - Environment variables / config files guide
   - Build command: flutter build apk --release

Output all modified/created files.
```

---

---

# ═══════════════════════════════════════════════════
# ANTIGRAVITY-SPECIFIC WORKFLOW TIPS
# ═══════════════════════════════════════════════════

## Manager View — How to run parallel agents for HomeSec

For PROMPT 4 (all remaining UI screens):
1. Open Manager View
2. Click "+ New Agent"
3. Agent 1: paste "AGENT 1 — PROFILE SECTION" section, set model: Claude Sonnet 4.6
4. Click "+ New Agent"
5. Agent 2: paste "AGENT 2 — ADMIN SECTION", same model
6. Click "+ New Agent"
7. Agent 3: paste "AGENT 3 — NOTIFICATIONS", same model
8. Click "Run All" — all 3 execute simultaneously
9. Review each agent's Artifact (file diffs) before confirming
10. Merge: confirm each agent's changes one by one

## Planning Mode — when to use it

Use PLANNING MODE for:
- Any prompt that creates 5+ files
- Any prompt that modifies existing files across multiple folders
- Phase transitions (major changes to architecture)

The agent will generate a plan Artifact:
→ Review the plan
→ Add comments if something looks wrong
→ Type "confirm" to execute

## Knowledge Base — save these items

After Phase 1 completes, save to Antigravity Knowledge Base:
1. "HomeSec design tokens" — paste AppColors values
2. "HomeSec folder structure" — paste the folder tree
3. "HomeSec mock data" — paste MockData class

These will be auto-injected into future agent contexts.

## Verification Prompts (use after each phase)

After Phase 2 (auth screens):
"Review all auth screens in lib/screens/auth/. Check that:
1. No Firebase imports exist
2. All colors use AppColors constants
3. All text uses AppTextStyles constants
4. Form validation works on empty submit
5. All routes are named routes
Generate an Artifact checklist showing pass/fail for each screen."

After Gate 1 (all UI):
"Run a full route audit of lib/utils/router.dart against all screens in lib/screens/.
List any route that exists in router.dart but has no corresponding screen file,
and any screen file that has no corresponding route. Generate an Artifact report."

After Phase 8 (Firebase wired):
"Review all Provider usages across lib/screens/. Check that:
1. No screen directly imports FirebaseFirestore or FirebaseAuth
2. All data comes from Provider.of() or Consumer widgets
3. All loading states are shown during async operations
Generate an Artifact checklist."
```
