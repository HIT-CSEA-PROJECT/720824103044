# EXPERIMENT 4

## IMPLEMENT AN APPLICATION THAT USES MULTI-THREADING

### AIM

To execute a computationally intensive task in a background isolate without blocking the Flutter user interface.

### ALGORITHM

1. Launch the Flutter application.
2. Display the multi-threading demonstration screen.
3. Wait for the user to press the Run Background Task button.
4. Start the summation operation using `Isolate.run()`.
5. Calculate the sum of numbers from 1 to 10,000,000 in the background isolate.
6. Receive the calculated result asynchronously.
7. Update the user interface using `setState()`.
8. Display the final calculated result on the screen.

### SOFTWARE REQUIREMENT

- Flutter SDK
- Dart SDK
- Android Studio / VS Code
- Firebase project
- Firebase Core package
- Cloud Firestore package (`cloud_firestore`)
- Android emulator or physical Android device
- Internet connection

### PROGRAM

**File name: `lib/main.dart`**

```dart
import 'dart:isolate';
import 'package:flutter/material.dart';

int calculateSum(int limit) {
  var total = 0;

  for (var i = 1; i <= limit; i++) {
    total += i;
  }

  return total;
}

Future<int> calculateInBackground(int limit) async {
  return Isolate.run(() => calculateSum(limit));
}

void main() => runApp(const IsolateDemo());

class IsolateDemo extends StatelessWidget {
  const IsolateDemo({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        home: const ComputePage(),
      );
}

class ComputePage extends StatefulWidget {
  const ComputePage({super.key});

  @override
  State<ComputePage> createState() => _ComputePageState();
}

class _ComputePageState extends State<ComputePage> {
  String result = 'Press the button to calculate.';
  bool loading = false;

  Future<void> runTask() async {
    setState(() {
      loading = true;
      result = 'Calculating in background...';
    });

    final answer = await calculateInBackground(10000000);

    if (!mounted) return;

    setState(() {
      loading = false;
      result = 'Sum from 1 to 10,000,000 = $answer';
    });
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          title: const Text('Multi-threading / Isolate'),
        ),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.memory, size: 64),
                Text(
                  result,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
                FilledButton(
                  onPressed: loading ? null : runTask,
                  child: Text(
                    loading ? 'Working...' : 'Run background task',
                  ),
                ),
              ],
            ),
          ),
        ),
      );
}
```

### EXECUTION COMMAND

1. Open the Flutter project in VS Code or Android Studio.
2. Replace the code in `lib/main.dart`.
3. Run the following commands:

```bash
flutter pub get
flutter run
```

### OUTPUT
![alt text](image-3.png)

- The application displays the title **Multi-threading / Isolate**.
- A memory icon and calculation message are displayed.
- Click **Run background task**.
- The application displays **Calculating in background...**.
- After calculation, the result is displayed:

```text
Sum from 1 to 10,000,000 = 50000005000000
```

### RESULT

Thus, a Flutter application using Dart Isolates was successfully developed to perform computationally intensive tasks in the background without blocking the main user interface.