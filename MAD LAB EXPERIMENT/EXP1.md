

# EXPERIMENT 1

## IMPLEMENT AN APPLICATION WITH BASIC LOGIN AND LANDING PAGE CREATION

### AIM

To design a Flutter application containing a login screen and a landing page displayed after successful authentication.

### ALGORITHM

1. Start the application.
2. Display the login page.
3. Enter email and password.
4. Validate both fields.
5. Compare the values with the demonstration credentials.
6. Navigate to the landing page on success; otherwise show an error.

### SOFTWARE REQUIREMENTS

- Flutter SDK
- Dart SDK
- Android Studio / VS Code
- Android Emulator or Android Device

### PROGRAM

**File Name: `lib/main.dart`**

```dart
import 'package:flutter/material.dart';

void main() => runApp(const CampusPulseLoginDemo());

class CampusPulseLoginDemo extends StatelessWidget {
  const CampusPulseLoginDemo({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'CampusPulse Login',
    theme: ThemeData(
      colorSchemeSeed: Colors.indigo,
      useMaterial3: true,
    ),
    home: const LoginPage(),
  );
}

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final email = TextEditingController();
  final password = TextEditingController();

  String? error;

  void login() {
    if (email.text.trim().isEmpty || password.text.isEmpty) {
      setState(() => error = 'Enter email and password.');
      return;
    }

    // Demonstration credentials only. Use FirebaseAuth in the real app.
    if (email.text.trim() == 'student@campus.edu' &&
        password.text == '123456') {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => HomePage(email: email.text.trim()),
        ),
      );
    } else {
      setState(() => error = 'Invalid demo credentials.');
    }
  }

  @override
  void dispose() {
    email.dispose();
    password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('CampusPulse')),
    body: Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.school,
              size: 76,
              color: Colors.indigo,
            ),
            const Text(
              'Welcome to CampusPulse',
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 24),
            TextField(
              controller: email,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                labelText: 'Email',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: password,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Password',
                border: OutlineInputBorder(),
              ),
            ),
            if (error != null)
              Padding(
                padding: const EdgeInsets.all(8),
                child: Text(
                  error!,
                  style: const TextStyle(color: Colors.red),
                ),
              ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: login,
                child: const Text('LOGIN'),
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Demo: student@campus.edu / 123456',
              style: TextStyle(color: Colors.grey),
            ),
          ],
        ),
      ),
    ),
  );
}

class HomePage extends StatelessWidget {
  final String email;

  const HomePage({
    super.key,
    required this.email,
  });

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text('CampusPulse Home'),
    ),
    body: Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.check_circle,
            color: Colors.green,
            size: 64,
          ),
          const Text(
            'Login successful!',
            style: TextStyle(fontSize: 24),
          ),
          Text('Welcome, $email'),
          const SizedBox(height: 16),
          const Card(
            child: ListTile(
              leading: Icon(Icons.search),
              title: Text('Lost & Found'),
            ),
          ),
        ],
      ),
    ),
  );
}
```

### EXECUTION COMMAND

Run the following commands in the terminal:

```bash
flutter pub get
flutter run
```

### DEMO LOGIN DETAILS

| Field | Value |
|---|---|
| Email | student@campus.edu |
| Password | 123456 |

### OUTPUT
![alt text](image.png)
**Login Screen:**

The application displays the CampusPulse login page with email and password fields and a LOGIN button.

**Successful Login:**

After entering valid login credentials, the application navigates to the landing page.

**Landing Page:**

```text
CampusPulse Home

Login successful!

Welcome, student@campus.edu

Lost & Found
```

**Invalid Login:**

When incorrect credentials are entered, the application displays:

```text
Invalid demo credentials.
```

### RESULT

Thus, a Flutter application with a basic login interface and landing page was implemented successfully.

