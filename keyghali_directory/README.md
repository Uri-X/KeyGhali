# Keyghali Directory 

A Flutter mobile application for discovering and managing city services and places in Kigali, Rwanda.

---

## Features

- **Authentication** — Email/password sign-up and sign-in via Firebase Auth
- **Directory** — Browse all places with real-time Firestore updates
- **Search & Filter** — Search by name/address, filter by category
- **My Listings** — Create, edit, and delete your own place listings
- **Place Detail** — Full info page with contact details and coordinates
- **Map View** — Google Maps with markers for all places in Kigali
- **Navigation** — Launch Google Maps directions from any listing
- **Settings** — Notification preferences and sign-out

---

## Tech Stack

| Layer | Technology |
|-------|-----------|
| Framework | Flutter (Dart) |
| Authentication | Firebase Auth (Email/Password) |
| Database | Cloud Firestore (real-time) |
| State Management | Provider (ChangeNotifier) |
| Maps | Google Maps Flutter |
| Location | Geolocator |

---

## Firestore Database Structure

### Collection: `users/{uid}`
| Field | Type | Description |
|-------|------|-------------|
| email | string | User email address |
| displayName | string | User display name |
| photoUrl | string | Profile photo URL |
| createdAt | timestamp | Account creation time |
| notificationsEnabled | boolean | Notification preference |

### Collection: `places/{placeId}`
| Field | Type | Description |
|-------|------|-------------|
| name | string | Place name |
| category | string | One of predefined categories |
| address | string | Physical address |
| contactNumber | string | Phone number |
| description | string | Description |
| latitude | number | GPS latitude |
| longitude | number | GPS longitude |
| createdBy | string | UID of creator |
| timestamp | timestamp | Creation/update time |

**Categories:** Hospital · Police Station · Library · Restaurant · Café · Park · Tourist Attraction · Utility Office · Other

---

## State Management

Two `ChangeNotifier` providers injected at the root via `MultiProvider`:

**`AuthProvider`** — Wraps Firebase Auth state stream. Exposes `AuthStatus` enum and routes between login and home screens via `_AuthGate`.

**`PlacesProvider`** — Manages two Firestore real-time streams (all places + user places). Applies in-memory search and category filtering via `filteredPlaces` getter.

---

## Project Structure

```
lib/
├── main.dart                    # Entry point, Firebase init, providers
├── firebase_options.dart        # FlutterFire CLI generated
├── models/
│   ├── place.dart               # Place data model
│   └── user_profile.dart        # UserProfile data model
├── services/
│   ├── auth_service.dart        # Firebase Auth operations
│   └── places_service.dart      # Firestore CRUD
├── providers/
│   ├── auth_provider.dart       # Auth state management
│   └── places_provider.dart     # Places state management
├── screens/
│   ├── home_screen.dart
│   ├── auth/
│   ├── directory/
│   ├── listings/
│   ├── map/
│   └── settings/
├── widgets/
│   ├── place_card.dart
│   └── category_badge.dart
└── utils/
    └── app_theme.dart
```

---

## Setup Instructions

1. Clone the repository
2. Run `flutter pub get`
3. Install FlutterFire CLI: `dart pub global activate flutterfire_cli`
4. Run `flutterfire configure` and select your Firebase project
5. Add your Google Maps API key to `android/app/src/main/AndroidManifest.xml`
6. Run `flutter run`

---

## Firebase Setup Required

- Enable **Email/Password** in Firebase Console → Authentication → Sign-in method
- Create **Firestore Database** in production mode
- Apply security rules from `firestore.rules`
- Create composite index for: `places` collection, fields: `createdBy ASC, timestamp DESC`