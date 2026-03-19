# 🏠 HomeSec – Progress Tracker
> IDE: Google Antigravity · AI: Claude Sonnet/Opus 4.6
> Strategy: UI/UX → Firebase → Python → Arduino (gate between each)
> Updated: 2026-03-19

## ✅ LEGEND
- [ ] Not started  [~] In progress  [x] Done  [!] Blocked

## ⚠️ PHASE GATES — Do NOT skip ahead
> GATE 1: Every screen renders with mock data. Zero crashes.
> GATE 2: Full Firebase auth + data. All screens pull real data.
> GATE 3: Python service detects faces, fires FCM, events appear in app.
> GATE 4: Arduino streams video, GPIO responds to app commands.

---
## TRACK A — UI / UX (Phases 1–5)
### PHASE 1 — Scaffold & Design System
- [x] 1.1 `flutter create homesec --org com.homesec`
- [x] 1.2 `pubspec.yaml` — UI-only packages (no Firebase yet)
- [x] 1.3 Full folder structure created (see master prompt)
- [x] 1.4 `lib/constants/app_colors.dart`
- [x] 1.5 `lib/constants/app_text_styles.dart` (Poppins)
- [x] 1.6 `lib/constants/app_theme.dart` (light + dark ThemeData)
- [x] 1.7 `lib/constants/mock_data.dart` (ALL mock objects for UI phase)
- [x] 1.8 `lib/utils/router.dart` (all named routes, no auth guard)
- [x] 1.9 `main.dart` (no Firebase, just theme + routes)
- [x] 1.10 Assets: logo.png + shield.svg in assets/images/
- [x] 1.11 AndroidManifest.xml permissions (INTERNET, CAMERA)
- [x] 1.12 Info.plist usage descriptions (camera, notifications)

### PHASE 2 — Auth Screens (UI Only)
- [x] 2.1 `lib/widgets/common/homesec_logo.dart` (animated shield)
- [x] 2.2 `lib/widgets/common/app_button.dart` (primary/secondary/danger)
- [x] 2.3 `lib/widgets/common/app_text_field.dart` (teal focus, eye toggle)
- [x] 2.4 `lib/widgets/common/secure_mode_toggle.dart` (bottom bar)
- [x] 2.5 `lib/screens/splash/splash_screen.dart`
- [x] 2.6 `lib/screens/welcome/welcome_screen.dart`
- [x] 2.7 `lib/screens/auth/login_screen.dart`
- [x] 2.8 `lib/screens/auth/signup_screen.dart`
- [x] 2.9 `lib/screens/auth/forgot_password_screen.dart`
- [x] 2.10 VERIFY: all auth routes work, validation shows on empty submit

### PHASE 3 — App Shell & Navigation
- [ ] 3.1 `lib/screens/home/main_shell.dart` (4-tab BottomNav)
- [ ] 3.2 Custom nav icons: Home / Registered / Events / Me
- [ ] 3.3 Dark navy AppBar with mock "Hello, Bean" + hamburger
- [ ] 3.4 IndexedStack (tab state preserved)
- [ ] 3.5 Mock unread badge on Events tab
- [ ] 3.6 Admin tab visibility (mock isAdmin = true for testing)
- [ ] 3.7 VERIFY: all 4 tabs switch, badge shows, no crashes

### PHASE 4 — Home Page & Camera Screens (UI Only)
- [ ] 4.1 `lib/screens/home/home_screen.dart` (Visitor Mode)
- [ ] 4.2 Home — Secure Mode (AnimatedContainer dark background)
- [ ] 4.3 `lib/widgets/home/camera_card_widget.dart`
- [ ] 4.4 `lib/screens/camera/camera_view_screen.dart`
- [ ] 4.5 `lib/screens/camera/warning_screen.dart`
- [ ] 4.6 VERIFY: toggle animates, camera view full-screen, warning routes

### PHASE 5 — All Remaining Screens (UI Only)
#### Profile
- [ ] 5.1 `lib/screens/profile/profile_screen.dart`
- [ ] 5.2 `lib/screens/profile/recordings_screen.dart`
- [ ] 5.3 `lib/screens/profile/snapshots_screen.dart`
- [ ] 5.4 `lib/screens/profile/profile_settings_screen.dart`
- [ ] 5.5 `lib/screens/profile/change_password_screen.dart`
- [ ] 5.6 `lib/screens/profile/message_center_screen.dart`
- [ ] 5.7 `lib/screens/profile/help_center_screen.dart`
#### Admin
- [ ] 5.8 `lib/screens/admin/registered_faces_screen.dart`
- [ ] 5.9 `lib/screens/admin/face_registration_screen.dart`
- [ ] 5.10 `lib/screens/admin/face_registration_form_screen.dart`
#### Notifications
- [ ] 5.11 `lib/screens/notifications/notifications_screen.dart`
#### Shared widgets
- [ ] 5.12 `lib/widgets/shared/shimmer_list_tile.dart`
- [ ] 5.13 `lib/widgets/shared/empty_state_widget.dart`
- [ ] 5.14 `lib/widgets/admin/face_list_tile.dart`
- [ ] 5.15 VERIFY: all screens show mock data, shimmer works, empty state works

---
## ✅ GATE 1 — UI COMPLETE
- [ ] Gate 1 passed — date: ___________

---
## TRACK B — FIREBASE (Phases 6–9)
### PHASE 6 — Firebase Setup & Models
- [ ] 6.1 Create Firebase project (Auth, Firestore, Storage, Realtime DB, FCM)
- [ ] 6.2 Add google-services.json + GoogleService-Info.plist
- [ ] 6.3 pubspec.yaml — add Firebase packages
- [ ] 6.4 Initialize Firebase in main.dart
- [ ] 6.5 `lib/models/user_model.dart`
- [ ] 6.6 `lib/models/face_model.dart`
- [ ] 6.7 `lib/models/event_model.dart`
- [ ] 6.8 `lib/models/recording_model.dart`
- [ ] 6.9 `lib/models/snapshot_model.dart`
- [ ] 6.10 `lib/models/device_model.dart`
- [ ] 6.11 Firestore security rules
- [ ] 6.12 Firebase Storage rules
- [ ] 6.13 Firestore composite indexes (events:timestamp, faces:registeredAt)

### PHASE 7 — Services & State Management
- [ ] 7.1 `lib/services/auth_service.dart`
- [ ] 7.2 `lib/services/firestore_service.dart`
- [ ] 7.3 `lib/services/storage_service.dart`
- [ ] 7.4 `lib/services/realtime_db_service.dart`
- [ ] 7.5 `lib/services/fcm_service.dart`
- [ ] 7.6 `lib/providers/auth_provider.dart`
- [ ] 7.7 `lib/providers/device_provider.dart`
- [ ] 7.8 `lib/providers/face_provider.dart`
- [ ] 7.9 `lib/providers/event_provider.dart`
- [ ] 7.10 `lib/providers/recording_provider.dart`
- [ ] 7.11 Wire MultiProvider in main.dart

### PHASE 8 — Wire Firebase Into Every Screen
- [ ] 8.1 Login → authService.signInWithEmail() + Google
- [ ] 8.2 Signup → authService.signUpWithEmail() + create Firestore user doc
- [ ] 8.3 Forgot password → authService.sendPasswordReset()
- [ ] 8.4 Auth state → auto-route on app open
- [ ] 8.5 Home secureMode toggle → writes Realtime DB
- [ ] 8.6 Notifications → eventProvider real-time stream
- [ ] 8.7 Registered faces → faceProvider real-time stream
- [ ] 8.8 Face registration → camera → Storage → Firestore
- [ ] 8.9 Recordings → recordingProvider stream
- [ ] 8.10 Snapshots → recordingProvider.snapshots stream
- [ ] 8.11 Profile settings → Firestore + Storage update
- [ ] 8.12 Change password → re-auth + updatePassword
- [ ] 8.13 FCM setup → permission, token save, message handling
- [ ] 8.14 FCM deep-link routing (unknown → warning, recognized → notifications)
- [ ] 8.15 Role guard on admin screens

### PHASE 9 — Cloud Functions
- [ ] 9.1 `functions/src/index.ts` (Node.js 20 TypeScript)
- [ ] 9.2 onUserCreated → default user doc (role: 'user')
- [ ] 9.3 onNewEvent → FCM to admins (unknown) or user (recognized)
- [ ] 9.4 onSecureModeChange → audit log
- [ ] 9.5 cleanupOldEvents → scheduled daily
- [ ] 9.6 Deploy: `firebase deploy --only functions`

---
## ✅ GATE 2 — FIREBASE COMPLETE
- [ ] Gate 2 passed — date: ___________

---
## TRACK C — PYTHON FACE RECOGNITION (Phase 10)
- [ ] 10.1 `python_service/requirements.txt`
- [ ] 10.2 `python_service/config.py`
- [ ] 10.3 `python_service/firebase_manager.py`
- [ ] 10.4 `python_service/face_recognizer.py`
- [ ] 10.5 `python_service/camera_stream.py`
- [ ] 10.6 `python_service/snapshot_manager.py`
- [ ] 10.7 `python_service/main.py`
- [ ] 10.8 Test: known face → 'recognized' event → FCM fires
- [ ] 10.9 Test: unknown face → snapshot saved → 'unknown' event → FCM fires

---
## ✅ GATE 3 — PYTHON SERVICE COMPLETE
- [ ] Gate 3 passed — date: ___________

---
## TRACK D — ARDUINO / ESP32-CAM (Phases 11–12)
> Language: C/C++ Arduino · IDE: Arduino IDE 2.x · Board: AI-Thinker ESP32-CAM

### Arduino IDE Setup (do before writing any firmware)
- [ ] 11.0a Install ESP32 board package via Boards Manager URL:
        https://dl.espressif.com/dl/package_esp32_index.json
- [ ] 11.0b Select board: Tools → Board → ESP32 Arduino → AI Thinker ESP32-CAM
- [ ] 11.0c Set Partition Scheme: Huge APP (3MB No OTA / 1MB SPIFFS)
- [ ] 11.0d Set PSRAM: Enabled
- [ ] 11.0e Install library "Firebase ESP32 Client" by Mobizt (Library Manager)
- [ ] 11.0f Install library "ArduinoJson" by Benoit Blanchon (Library Manager)

### Firmware Files (all in arduino/homesec_firmware/ sketch folder)
- [ ] 11.1 `config.h` — #define constants: WiFi, Firebase, GPIO pins, timing, camera pins
- [ ] 11.2 `camera_setup.h` — initCamera() function, sensor settings, PSRAM detection
- [ ] 11.3 `wifi_manager.h` — connectWiFi(), maintainWiFi(), getLocalIP() functions
- [ ] 11.4 `firebase_manager.h` — initFirebase(), pollFirebase(), writeHeartbeat(),
        registerDeviceIP() using FirebaseESP32 C++ API
- [ ] 11.5 `alarm_controller.h` — non-blocking buzzer via millis(), updateAlarm(), updateLight()
- [ ] 11.6 `homesec_firmware.ino` — setup() and loop() entry point, includes all headers,
        wires all modules together, Serial debug output every 5s
- [ ] 11.7 `arduino/README.md` — wiring ASCII diagram, IDE settings table,
        Library Manager install steps, upload procedure, troubleshooting table

### Firmware Verification (Serial Monitor at 115200 baud)
- [ ] 11.8 Camera initializes without error ("Camera initialized OK")
- [ ] 11.9 WiFi connects and prints IP address
- [ ] 11.10 Firebase connects ("Firebase initialized")
- [ ] 11.11 Device IP written to Firebase Realtime DB (/devices/.../ipAddress)
- [ ] 11.12 Status block prints every 5s with correct mode values

### Hardware Integration Testing
- [ ] 12.1 MJPEG stream accessible in browser: http://{ESP32_IP}/stream
- [ ] 12.2 Flutter CameraViewScreen loads real MJPEG via Image.network(url)
- [ ] 12.3 App sets alarmState=true in Firebase → buzzer blinks within 2s
- [ ] 12.4 App sets lightState=true in Firebase → LED turns on within 2s
- [ ] 12.5 App toggles secureMode → ESP32 reads correctly via pollFirebase()
- [ ] 12.6 Python service reads frames from ESP32 MJPEG stream
- [ ] 12.7 Full end-to-end: unknown face → Python detects → event saved →
        FCM fires → Flutter shows WarningScreen → hardware alarm responds

---
## ✅ GATE 4 — ARDUINO COMPLETE
- [ ] Gate 4 passed — date: ___________

---
## TRACK E — POLISH (Phase 13)
- [ ] 13.1 App icon (flutter_launcher_icons)
- [ ] 13.2 Native splash (flutter_native_splash)
- [ ] 13.3 Shimmer on all list screens
- [ ] 13.4 Empty states on all list screens
- [ ] 13.5 Global error handler
- [ ] 13.6 Offline detection banner
- [ ] 13.7 Android release signing config
- [ ] 13.8 `flutter analyze` → 0 issues
- [ ] 13.9 `flutter build apk --release` passes

---
## 🎨 DESIGN TOKENS
| Token | Value |
|---|---|
| Primary Dark | `#0D1B2A` |
| Accent Teal | `#00C9B1` |
| Background | `#E8F4F8` |
| Card Dark | `#152336` |
| Danger Red | `#E53935` |
| Success Green | `#00C853` |
| Font | Poppins (GoogleFonts) |
