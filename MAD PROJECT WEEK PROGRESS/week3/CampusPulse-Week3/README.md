# CampusPulse — Week 3 Progress

## Week 3 focus: Firebase Authentication and user profile storage

Week 3 builds on the Week 2 login and registration screens by connecting the forms to Firebase services.

### Implemented
- Firebase initialization entry point.
- Firebase Authentication email/password sign-in.
- Firebase Authentication account creation.
- User display name update after registration.
- Firestore `users` collection profile document containing UID, name, email, and server-side creation timestamp.
- Authentication state listener to route signed-in users to the home screen and signed-out users to Login.
- Sign-out action from the home screen.
- Loading indicators and user-friendly authentication error messages.

### Firebase setup required before running

The repository intentionally does not contain private Firebase configuration. The included `lib/firebase/firebase_options.dart` is a compile-time placeholder. Replace it with the real options generated for your Firebase project before running the app.

1. Open your Firebase project in the Firebase Console.
2. Register the Android app using the exact application ID in `android/app/build.gradle.kts`.
3. Enable **Authentication → Sign-in method → Email/Password**.
4. Create a Cloud Firestore database. Use the region selected for your project (the existing project setup was intended for `asia-south1`).
5. Install/configure FlutterFire CLI if it is not already installed:

   ```bash
   dart pub global activate flutterfire_cli
   flutterfire configure
   ```

6. Select the CampusPulse Firebase project and Android app. Use the generated `firebase_options.dart` to replace `lib/firebase/firebase_options.dart` in this Week 3 folder. Keep the import in `lib/main.dart` unchanged if the generated file is saved at the same path.
7. Run:

   ```bash
   flutter pub get
   flutter run
   ```

### Firestore security rules

Use rules that allow an authenticated user to read and write only their own profile document. Review and deploy these rules in the Firebase Console:

```text
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /users/{userId} {
      allow read, create, update: if request.auth != null
        && request.auth.uid == userId;
      allow delete: if request.auth != null
        && request.auth.uid == userId;
    }
  }
}
```

### Test checklist
- [ ] Register a new account with a name, email, and password.
- [ ] Confirm the user appears in Firebase Authentication.
- [ ] Confirm a matching profile document appears in Firestore `users`.
- [ ] Sign out and verify the app returns to Login.
- [ ] Sign in with the created account and verify the Home screen opens.
- [ ] Try an incorrect password and verify an error message appears.

### Notes
- Firebase configuration values are not included in this archive. Do not commit service-account private keys or other server credentials.
- The app's Firebase integration cannot connect until the generated platform options are added and Email/Password sign-in is enabled in Firebase Console.
- Flutter build/runtime verification must be completed after Firebase configuration on the development machine.
![alt text](<Screenshot 2026-12-22 143851.png>) ![alt text](<Screenshot 2026-12-22 143916.png>)