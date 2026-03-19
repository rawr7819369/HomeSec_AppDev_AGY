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