# EX NO: 10

# DEVELOP A MOBILE APPLICATION FOR SIMPLE NEEDS (MINI PROJECT)

## AIM

To develop CampusPulse, a Flutter-based campus lost-and-found mobile application that allows students and faculty members to register, authenticate, report lost or found items, view reports, upload item photographs, and identify possible matches using Firebase services.

## SOFTWARE REQUIREMENT

### Hardware Requirements

- Computer or laptop.
- Android smartphone or Android emulator.
- Minimum 8 GB RAM recommended.
- Internet connection.

### Software Requirements

- Windows 11 Operating System.
- Flutter SDK.
- Dart SDK.
- Android Studio.
- Visual Studio Code.
- Android SDK and Emulator.
- Firebase Console.
- Firebase Authentication.
- Cloud Firestore.
- Firebase Storage.
- Git and GitHub.

### Flutter Packages

- firebase_core
- firebase_auth
- cloud_firestore
- firebase_storage
- image_picker
- provider (if used in the application)
- Other supporting Flutter packages included in the project.

## THEORY

CampusPulse is a Flutter-based Android mobile application developed to simplify the lost-and-found management process within a college campus.

The application provides a centralized platform where students and faculty members can report lost or found belongings and access information about reported items.

The application uses Firebase services for authentication, cloud database management, and image storage.

## MAIN FEATURES

### 1. User Authentication

- Students and faculty members can register using their account details.
- Existing users can sign in using email and password.
- Password reset functionality is provided.
- Firebase Authentication manages user authentication.

### 2. Dashboard

- Provides the main navigation interface after successful login.
- Displays options for lost and found reports.
- Allows users to access report-related features.

### 3. Lost and Found Reports

- Users can create reports for lost or found belongings.
- Item details and campus location can be entered.
- Reports are stored in Cloud Firestore.

### 4. Image Upload

- Users can attach photographs of reported items.
- Firebase Storage is used to store uploaded images.
- Image URLs can be associated with report documents.

### 5. My Reports

- Users can view their own submitted reports.
- Report information is retrieved from Firestore.
- Reports are associated with the authenticated user.

### 6. Report Matching

- The application provides a matching service to identify possible relationships between lost and found reports.
- Matching can use available report information such as item details and location.

### 7. Firebase Integration

- Firebase Authentication handles user accounts.
- Cloud Firestore stores report information.
- Firebase Storage manages uploaded photographs.

## ALGORITHM

1. Launch the CampusPulse application.
2. Register or authenticate the user using Firebase Authentication.
3. Display the dashboard after successful login.
4. Select the Lost Item or Found Item reporting option.
5. Enter the item name, description, and campus location.
6. Select and upload an item photograph to Firebase Storage, when required.
7. Save the report information and image reference in Cloud Firestore.
8. Display the submitted report in the report listing.
9. Use the My Reports section to view the user's submitted reports.
10. Use the matching service to identify possible lost-and-found matches.
11. Retrieve and display the required information from Firebase.
12. Execute the application and verify its functionalities.

## CAMPUSPULSE PROJECT FOLDER STRUCTURE

```text
CampusPulse/
│
├── android/
│   ├── app/
│   │   ├── src/
│   │   │   └── main/
│   │   │       ├── AndroidManifest.xml
│   │   │       └── kotlin/
│   │   ├── google-services.json
│   │   └── build.gradle.kts
│   ├── gradle/
│   └── settings.gradle.kts
│
├── assets/
│   ├── images/
│   └── icons/
│
├── lib/
│   ├── main.dart
│   ├── app.dart
│   │
│   ├── core/
│   │   ├── constants/
│   │   ├── services/
│   │   ├── theme/
│   │   └── utils/
│   │
│   ├── features/
│   │   ├── authentication/
│   │   │   ├── login/
│   │   │   ├── register/
│   │   │   └── password_reset/
│   │   │
│   │   ├── dashboard/
│   │   ├── lost_items/
│   │   ├── found_items/
│   │   ├── my_reports/
│   │   └── matching/
│   │
│   ├── models/
│   │   ├── user_model.dart
│   │   └── report_model.dart
│   │
│   └── routes/
│       └── app_routes.dart
│
├── test/
│   └── widget_test.dart
│
├── pubspec.yaml
├── pubspec.lock
├── analysis_options.yaml
├── .gitignore
└── README.md
```

## PROGRAM (main.dart)

```dart
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp();

  runApp(const CampusPulseApp());
}

class CampusPulseApp extends StatelessWidget {
  const CampusPulseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CampusPulse',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.indigo,
        useMaterial3: true,
      ),
      home: const CampusHomePage(),
    );
  }
}

class CampusHomePage extends StatelessWidget {
  const CampusHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('CampusPulse'),
      ),
      body: const Center(
        child: Text(
          'Welcome to CampusPulse',
          style: TextStyle(fontSize: 22),
        ),
      ),
    );
  }
}
```

## EXECUTION COMMAND

Install the required Firebase packages:

```bash
flutter pub add firebase_core firebase_auth cloud_firestore firebase_storage image_picker
```

Configure the Firebase project and connect the Android application.

Then execute:

```bash
flutter pub get
flutter run
```

## GIT REPOSITORY LINK

[CampusPulse – GitHub Repository](https://github.com/dushh7/CampusPulse)

## OUTPUT

![alt text](image-9.png)

![alt text](image-10.png)

![alt text](image-11.png)

![alt text](image-12.png)


The CampusPulse application contains the following screens and functionalities:

1. Login screen.
2. Registration screen.
3. Dashboard screen.
4. Lost Item reporting screen.
5. Found Item reporting screen.
6. Image uploading functionality.
7. My Reports screen.
8. Report matching functionality.

## RESULT

Thus, the CampusPulse mini project was developed using Flutter and Dart with Firebase integration. The application provides user authentication, lost-and-found item reporting, image uploading, report management, and matching functionality to support efficient lost-and-found management within a college campus.
