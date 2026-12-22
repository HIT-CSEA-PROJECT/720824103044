# EXP NO: 6

# IMPLEMENT AN APPLICATION THAT CREATES AN ALERT UPON RECEIVING A MESSAGE

## AIM

To develop a Flutter mobile application that generates an alert notification when a new message is received in a campus messaging application.

## ALGORITHM

1. Launch the Flutter application.
2. Initialize Flutter bindings and the notification plugin.
3. Configure Android notification settings.
4. Create a notification channel named Incoming Messages.
5. Display the Message Alert screen.
6. Wait for the user to press the Simulate Incoming Message button.
7. Generate a sample incoming message.
8. Create notification details with high importance and priority.
9. Display the notification using the plugin's `show()` method.
10. Observe the message alert in the Android notification panel.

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

final plugin = FlutterLocalNotificationsPlugin();

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await plugin.initialize(
    const InitializationSettings(
      android: AndroidInitializationSettings('@mipmap/ic_launcher'),
    ),
  );

  runApp(const MessageAlertDemo());
}

class MessageAlertDemo extends StatelessWidget {
  const MessageAlertDemo({super.key});

  Future<void> receiveSampleMessage() async {
    final androidPlugin = plugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>();

    await androidPlugin?.requestNotificationsPermission();

    const details = NotificationDetails(
      android: AndroidNotificationDetails(
        'messages',
        'Incoming Messages',
        channelDescription:
            'Alerts when a campus message is received',
        importance: Importance.max,
        priority: Priority.high,
      ),
    );

    // Simulates receiving a message.
    // A real remote message requires Firebase Cloud Messaging.

    await plugin.show(
      2,
      'New message received',
      'A campus member sent you a message.',
      details,
    );
  }

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Scaffold(
          appBar: AppBar(
            title: const Text('Message Alert'),
          ),
          body: Center(
            child: FilledButton(
              onPressed: receiveSampleMessage,
              child: const Text('Simulate incoming message'),
            ),
          ),
        ),
      );
}
```

## EXECUTION COMMAND

Install the notification package:

```bash
flutter pub add flutter_local_notifications
```

Run the application:

```bash
flutter pub get
flutter run
```

## OUTPUT

![alt text](image-5.png)

1. The application displays the Message Alert screen.
2. A **Simulate incoming message** button appears.
3. When the button is pressed, a sample message notification is generated.
4. The Android notification panel displays:

**Title:** New message received

**Message:** A campus member sent you a message.

**Notification Channel:** Incoming Messages

## RESULT

Thus, a Flutter mobile application was successfully developed to demonstrate an alert notification upon receiving a simulated campus message using the `flutter_local_notifications` package.