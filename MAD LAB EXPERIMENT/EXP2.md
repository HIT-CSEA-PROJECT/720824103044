

# EXPERIMENT 2

## DEVELOP AN APPLICATION THAT USES LAYOUT MANAGERS AND EVENT LISTENERS

### AIM

To create a responsive interface using Flutter layout widgets and handle user actions through event callbacks.

### ALGORITHM

1. Launch the application.
2. Arrange service cards using Row and Expanded.
3. Display a category selector using DropdownButton.
4. Register button and card tap callbacks.
5. Update the tap count and selected category using setState.
6. Display feedback using SnackBar.

### SOFTWARE REQUIREMENT

- Flutter SDK
- Dart SDK
- Android Studio / VS Code
- Android emulator or device

### PROGRAM

**File Name: `lib/main.dart`**

```dart
import 'package:flutter/material.dart';

void main() => runApp(const LayoutDemo());

class LayoutDemo extends StatelessWidget {
  const LayoutDemo({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: ThemeData(colorSchemeSeed: Colors.teal),
    home: const LayoutPage(),
  );
}

class LayoutPage extends StatefulWidget {
  const LayoutPage({super.key});

  @override
  State<LayoutPage> createState() => _LayoutPageState();
}

class _LayoutPageState extends State<LayoutPage> {
  int taps = 0;
  String selected = 'No category selected';

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text('CampusPulse - Layouts'),
    ),

    body: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'Campus Services',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          Row(
            children: [
              Expanded(
                child: _tile(Icons.search, 'Find Item'),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _tile(Icons.add_box, 'Report Item'),
              ),
            ],
          ),

          const SizedBox(height: 20),

          const Text('Choose a category'),

          DropdownButton<String>(
            isExpanded: true,
            value: selected == 'No category selected'
                ? null
                : selected,
            hint: const Text('Select category'),
            items: [
              'Electronics',
              'Books',
              'ID Cards',
              'Others'
            ].map((v) => DropdownMenuItem(
              value: v,
              child: Text(v),
            )).toList(),

            onChanged: (v) => setState(
              () => selected = v ?? selected,
            ),
          ),

          Text(selected),

          const Spacer(),

          Text(
            'Button clicked $taps time(s)',
            textAlign: TextAlign.center,
          ),

          FilledButton.icon(
            onPressed: () => setState(() => taps++),
            icon: const Icon(Icons.touch_app),
            label: const Text('Tap to trigger event'),
          ),
        ],
      ),
    ),
  );

  Widget _tile(IconData icon, String label) => Card(
    child: InkWell(
      onTap: () => ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('$label selected'),
        ),
      ),

      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [
            Icon(icon, size: 34),
            const SizedBox(height: 8),
            Text(label),
          ],
        ),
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

### OUTPUT
![alt text](image-1.png)

**1. Campus Services Screen**

The application displays two service cards:

- Find Item
- Report Item

**2. Category Selection**

The dropdown menu displays the following categories:

- Electronics
- Books
- ID Cards
- Others

**3. Event Listener**

When the user clicks the service cards, a SnackBar message is displayed.

**4. Button Event**

When the user clicks the button, the tap count is increased.

Example:

```text
CampusPulse - Layouts

Campus Services

Find Item       Report Item

Choose a category

Select category

Button clicked 1 time(s)

Tap to trigger event
```

### RESULT

Thus, Flutter layout widgets and event listeners were implemented successfully.

