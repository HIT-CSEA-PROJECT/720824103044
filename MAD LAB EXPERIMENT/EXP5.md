# EXP NO: 5

# DEVELOP AN APPLICATION THAT MAKES USE OF NOTIFICATION MANAGER

## AIM

To develop a Flutter mobile application that displays local notifications using the Android Notification Manager through the `flutter_local_notifications` package.

## ALGORITHM

1. Launch the Flutter application.
2. Initialize Flutter bindings.
3. Create an instance of the local notification plugin.
4. Initialize the Android notification settings.
5. Request notification permission if required.
6. Create a notification channel named CampusPulse Alerts.
7. Display the application screen with a Show Notification button.
8. Wait for the user to press the button.
9. Call the notification plugin's `show()` method.
10. Display the notification in the Android notification panel.

## SOFTWARE REQUIREMENT

- Flutter SDK
- Dart SDK
- Android Studio / VS Code
- `flutter_local_notifications` package
- Android emulator or physical Android device
- Android 13 or above notification permission support

## PROGRAM

**File: `lib/main.dart`**

```dart
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

final notifications = FlutterLocalNotificationsPlugin();

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  const android = AndroidInitializationSettings(
    '@mipmap/ic_launcher',
  );

  await notifications.initialize(
    const InitializationSettings(android: android),
  );

  runApp(const NotificationDemo());
}

class NotificationDemo extends StatelessWidget {
  const NotificationDemo({super.key});

  Future<void> showNotification() async {
    final androidPlugin = notifications
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>();

    await androidPlugin?.requestNotificationsPermission();

    const details = NotificationDetails(
      android: AndroidNotificationDetails(
        'campuspulse_channel',
        'CampusPulse Alerts',
        channelDescription:
            'Campus lost and found notifications',
        importance: Importance.max,
        priority: Priority.high,
      ),
    );

    await notifications.show(
      1,
      'CampusPulse',
      'You have a new campus update.',
      details,
    );
  }

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Scaffold(
          appBar: AppBar(
            title: const Text('Notification Manager'),
          ),
          body: Center(
            child: FilledButton.icon(
              onPressed: showNotification,
              icon: const Icon(Icons.notifications_active),
              label: const Text('Show Notification'),
            ),
          ),
        ),
      );
}
```

## EXECUTION COMMAND

First, add the notification package:

```bash
flutter pub add flutter_local_notifications
```

Then run the application:

```bash
flutter pub get
flutter run
```

## OUTPUT

![alt text](image-4.png)

1. The application displays the Notification Manager screen.
2. A **Show Notification** button is displayed.
3. When the button is pressed, a local notification is generated.
4. The Android notification panel displays:

**Title:** CampusPulse

**Message:** You have a new campus update.

**Notification Channel:** CampusPulse Alerts

## RESULT

Thus, a Flutter mobile application using the `flutter_local_notifications` package was successfully developed to generate and display local notifications through the Android Notification Manager.