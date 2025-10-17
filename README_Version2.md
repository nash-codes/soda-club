```markdown
# Soda Club (Flutter)

This repository contains a minimal Flutter app entry point for "Soda Club" with Firebase initialization and placeholder screens:

- LeaderboardScreen
- SodaDetailScreen
- AddRatingScreen
- ProfileScreen

What I added:
- lib/main.dart: Firebase.initializeApp() and named routes.
- lib/screens/*.dart: Placeholder screens with simple navigation and UI.
- pubspec.yaml: Minimal dependencies (firebase_core).

Next steps to run locally:
1. Install Flutter and ensure `flutter` is on your PATH.
2. Run `flutter pub get`.
3. Configure Firebase for your platforms:
   - Use the Firebase console to create a project and add iOS/Android apps.
   - Download and add the platform-specific config files (GoogleService-Info.plist for iOS, google-services.json for Android).
   - (Optional, recommended) Run `flutterfire configure` to generate firebase_options.dart and then update main.dart to initialize with those options:
     ```
     import 'firebase_options.dart';
     await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
     ```
4. Add other Firebase packages you need (e.g. cloud_firestore, firebase_auth) and implement real data flows.
5. Run the app: `flutter run`.

This is a starting point — replace mock data with Firestore or Realtime Database queries and add auth as needed.
```