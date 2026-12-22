# EX NO: 9

# DEVELOP A MOBILE APPLICATION TO SEND AN EMAIL

## AIM

To develop a Flutter mobile application that prepares an email with recipient, subject, and message details and opens the device's installed email application.

## ALGORITHM

1. Launch the Flutter application.
2. Enter the recipient email address, subject, and message.
3. Construct a mailto URI using the entered email details.
4. Use the `url_launcher` package to launch the URI.
5. Open the external email application.
6. Automatically fill in the recipient, subject, and message in the email composer.
7. Review the email content.
8. Tap the Send button in the email application.
9. Send the email successfully using the email client.

## SOFTWARE REQUIREMENT

- Flutter SDK
- Dart SDK
- Android Studio
- Android Emulator or Android Device
- `url_launcher` package
- Internet connection
- Installed email application (Gmail or any compatible email client)

## PROGRAM

**File: `lib/main.dart`**

```dart id="eml926"
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

void main() => runApp(const EmailDemo());

class EmailDemo extends StatelessWidget {
  const EmailDemo({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        home: const EmailPage(),
      );
}

class EmailPage extends StatefulWidget {
  const EmailPage({super.key});

  @override
  State<EmailPage> createState() => _EmailPageState();
}

class _EmailPageState extends State<EmailPage> {
  final to = TextEditingController(
    text: 'helpdesk@campus.edu',
  );

  final subject = TextEditingController(
    text: 'CampusPulse enquiry',
  );

  final body = TextEditingController(
    text: 'Hello, I need assistance with a campus report.',
  );

  Future<void> compose() async {
    final uri = Uri(
      scheme: 'mailto',
      path: to.text.trim(),
      queryParameters: {
        'subject': subject.text,
        'body': body.text,
      },
    );

    if (!await launchUrl(
      uri,
      mode: LaunchMode.externalApplication,
    ) && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'No email application is available.',
          ),
        ),
      );
    }
  }

  @override
  void dispose() {
    to.dispose();
    subject.dispose();
    body.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          title: const Text('Send an Email'),
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              TextField(
                controller: to,
                decoration: const InputDecoration(
                  labelText: 'Recipient email',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: subject,
                decoration: const InputDecoration(
                  labelText: 'Subject',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: body,
                maxLines: 5,
                decoration: const InputDecoration(
                  labelText: 'Message',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: compose,
                icon: const Icon(Icons.email),
                label: const Text('Open email app'),
              ),
            ],
          ),
        ),
      );
}
```

## EXECUTION COMMAND

Install the required package:

```bash
flutter pub add url_launcher
```

Run the application:

```bash
flutter pub get
flutter run
```

## OUTPUT

![alt text](image-8.png)

1. The application displays the **Send an Email** screen.
2. Recipient email, subject, and message fields are displayed.
3. Enter the required email details.
4. Click the **Open email app** button.
5. The installed email application opens with the entered details automatically filled in.
6. Review the email and tap **Send** to send it.

## RESULT

Thus, a Flutter mobile application was successfully developed to prepare an email with recipient, subject, and message details and open the device's installed email application using the `url_launcher` package.