# HomeSec App — Instructions & Reference Guide

## 🔐 Accounts & Login

### Admin Account
| Field | Value |
|-------|-------|
| **Email** | `ib12cfd@gmail.com` |
| **Name** | Lord Ivan Bautista |
| **Role** | `admin` |
| **Login Method** | Google Sign-In |
| **UID** | `vDGWA5bbhQcT8paHDLuJtQ7lwgA3` |

> [!TIP]
> As admin you see the **Registered** tab (face management) in the bottom nav. Regular users only see Home, Events, and Me.

### Creating New User Accounts
1. Open the app → tap **Sign Up**
2. Enter email + password → account created with role `user`
3. OR use **Google Sign-In** → account auto-created

### Promoting a User to Admin
In [Firebase Console → Firestore](https://console.firebase.google.com/project/homesec-app/firestore):
1. Go to `users` collection
2. Find the user document (document ID = their UID)
3. Change `role` field from `"user"` to `"admin"`

---

## 🔥 Firebase Configuration

### Project Details
| Field | Value |
|-------|-------|
| **Project ID** | `homesec-app` |
| **Auth Domain** | `homesec-app.firebaseapp.com` |
| **Database URL (RTDB)** | `https://homesec-app-default-rtdb.firebaseio.com` |
| **Storage Bucket** | `homesec-app.firebasestorage.app` |
| **Web App ID** | `1:331991088032:web:9098b2e4754fbd1dfa42c5` |
| **Google Sign-In Client ID** | `388214051579-njnif8npdtf40bh6sttrlae4lpf5rm26.apps.googleusercontent.com` |

### Firebase Services Used
| Service | Purpose | Plan |
|---------|---------|------|
| **Authentication** | Email/Password + Google Sign-In | Free (Spark) |
| **Cloud Firestore** | User profiles, events, faces, recordings metadata | Free (Spark) |
| **Realtime Database** | Device state (secure mode, alarm, light) | Free (Spark) |
| **Storage** | Face images, recordings, snapshots | Free (Spark) |
| **Cloud Messaging** | Push notifications (FCM) | Free (Spark) |

### Firebase Console Links
- [Project Overview](https://console.firebase.google.com/project/homesec-app/overview)
- [Authentication](https://console.firebase.google.com/project/homesec-app/authentication/users)
- [Firestore](https://console.firebase.google.com/project/homesec-app/firestore)
- [Realtime Database](https://console.firebase.google.com/project/homesec-app/database/homesec-app-default-rtdb/data)
- [Storage](https://console.firebase.google.com/project/homesec-app/storage)

---

## 📱 Running the App

### Run on Chrome (Web)
```bash
flutter run -d chrome
```

### Build APK (Android)
```bash
flutter build apk --release
```
APK output: `build/app/outputs/flutter-apk/app-release.apk`

### Run Flutter Analysis
```bash
flutter analyze
```

---

## 🗂️ Firestore Collections

| Collection | Document ID | Key Fields |
|-----------|-------------|------------|
| `users` | `{uid}` | name, email, role, phone, photoUrl, createdAt |
| `events` | auto-generated | type, faceName, faceId, timestamp, read |
| `faces` | auto-generated | name, imageUrl, createdAt, createdBy |
| `recordings` | auto-generated | type (`recording`/`snapshot`), url, thumbnailUrl, timestamp, deviceId |

---

## 🏗️ Realtime Database Structure

```
devices/
  homesec_device_01/
    secureMode: false
    visitorMode: true
    lightState: false
    alarmState: false
    lastSeen: "2026-03-23T..."
```

---

## 🔒 Security Rules

### Firestore Rules (deployed)
- **Current**: Open read/write until `2026-04-22` for development
- **File**: `firestore.rules`

### Realtime Database Rules (deployed)
- **Current**: Authenticated users can read/write to `/devices`
- **File**: `database.rules.json`

### Deploying Rule Changes
```bash
firebase use homesec-app
firebase deploy --only firestore:rules
firebase deploy --only database
```

---

## 🧭 App Navigation

### Bottom Navigation Tabs
| Tab | Screen | Visibility |
|-----|--------|-----------|
| **Home** | Dashboard, camera card, secure mode toggle, events | All users |
| **Registered** | Face management (view/add/delete faces) | Admin only |
| **Events** | Notification list with unread badges | All users |
| **Me** | Profile, recordings, snapshots, settings, logout | All users |

### All App Screens
| Route | Screen | Notes |
|-------|--------|-------|
| `/splash` | Splash (auto-login check) | Entry point |
| `/welcome` | Welcome (login/signup buttons) | Unauthenticated |
| `/login` | Login (email + Google) | — |
| `/signup` | Sign Up (email) | — |
| `/forgot-password` | Forgot Password | — |
| `/home` | Main Shell (tabs) | Authenticated |
| `/camera-view` | Live Camera View | — |
| `/warning` | Motion Warning Alert | — |
| `/registered-faces` | Registered Faces List | Admin only |
| `/face-registration` | Camera Face Capture | Admin only |
| `/face-registration-form` | Face Name + Save | Admin only |
| `/notifications` | Event Notifications | — |
| `/profile` | Profile / Me tab | — |
| `/recordings` | Camera Recordings | — |
| `/snapshots` | Photo Snapshots Grid | — |
| `/profile-settings` | Edit Profile Info | — |
| `/change-password` | Change Password | — |
| `/message-center` | Message Center | — |
| `/help-center` | Help Center | — |

---

## 📦 Key Dependencies

| Package | Version | Purpose |
|---------|---------|---------|
| `firebase_core` | ^3.12.1 | Firebase initialization |
| `firebase_auth` | ^5.5.1 | Authentication |
| `cloud_firestore` | ^5.6.5 | Firestore database |
| `firebase_storage` | ^12.4.4 | File uploads |
| `firebase_database` | ^11.3.4 | Realtime Database |
| `firebase_messaging` | ^15.2.4 | Push notifications |
| `google_sign_in` | ^6.3.0 | Google Sign-In (mobile) |
| `provider` | ^6.1.5 | State management |
| `google_fonts` | ^6.2.1 | Typography |
| `cached_network_image` | ^3.4.1 | Cached images |
| `intl` | ^0.19.0 | Date formatting |

---

## 🐛 Troubleshooting

### "Cannot parse Firebase url" error
- **Cause**: Missing `databaseURL` in `firebase_options.dart`
- **Fix**: Ensure all platform configs include `databaseURL: 'https://homesec-app-default-rtdb.firebaseio.com'`

### "Permission denied" on RTDB
- **Cause**: Realtime Database security rules don't allow access
- **Fix**: Deploy rules: `firebase deploy --only database`

### Google Sign-In not working on Web
- **Cause**: Missing client ID meta tag in `web/index.html`
- **Fix**: Ensure `<meta name="google-signin-client_id" content="388214051579-...">` is in `web/index.html`

### Can't see "Registered" tab
- **Cause**: User role is `user`, not `admin`
- **Fix**: In Firestore Console, change the user's `role` field to `admin`

### Windows Developer Mode required
- **Fix**: Open Settings → Developer Settings → enable Developer Mode
- Or run: `start ms-settings:developers`
