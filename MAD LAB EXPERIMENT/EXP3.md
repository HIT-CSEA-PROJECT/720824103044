# EXPERIMENT 3

## DEVELOP AN APPLICATION THAT MAKES USE OF DATABASES

### AIM
To develop a Flutter mobile application that uses Firebase Cloud Firestore to store, retrieve and display campus lost-and-found reports.

### ALGORITHM

1. Initialize Firebase in the Flutter application.
2. Connect the application to Firebase Cloud Firestore.
3. Create a collection named `reports`.
4. Enter the item name and location.
5. Validate the entered information.
6. Store the report using the Firestore `add()` method.
7. Retrieve reports using a Firestore stream.
8. Display the retrieved reports using a ListView.
9. Verify that the reports remain available after restarting the application.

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
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const DatabaseDemo());
}

class DatabaseDemo extends StatelessWidget {
  const DatabaseDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.indigo),
      home: const ReportPage(),
    );
  }
}

class ReportPage extends StatefulWidget {
  const ReportPage({super.key});

  @override
  State<ReportPage> createState() => _ReportPageState();
}

class _ReportPageState extends State<ReportPage> {
  final item = TextEditingController();
  final location = TextEditingController();

  final reports = FirebaseFirestore.instance
      .collection('reports');

  Future<void> saveReport() async {
    if (item.text.trim().isEmpty ||
        location.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter all details'),
        ),
      );
      return;
    }

    await reports.add({
      'item': item.text.trim(),
      'location': location.text.trim(),
      'createdAt': FieldValue.serverTimestamp(),
    });

    item.clear();
    location.clear();

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Report saved successfully!'),
      ),
    );
  }

  @override
  void dispose() {
    item.dispose();
    location.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('CampusPulse - Firebase Reports'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: item,
              decoration: const InputDecoration(
                labelText: 'Item name',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: location,
              decoration: const InputDecoration(
                labelText: 'Found/Lost location',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: saveReport,
              child: const Text('Save Report'),
            ),
            const Divider(),
            const Text(
              'Saved Campus Reports',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            Expanded(
              child: StreamBuilder<QuerySnapshot>(
                stream: reports.snapshots(),
                builder: (context, snapshot) {
                  if (snapshot.hasError) {
                    return const Center(
                      child: Text('Unable to load reports'),
                    );
                  }

                  if (snapshot.connectionState ==
                      ConnectionState.waiting) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  }

                  final data = snapshot.data!.docs;

                  if (data.isEmpty) {
                    return const Center(
                      child: Text('No reports available'),
                    );
                  }

                  return ListView.builder(
                    itemCount: data.length,
                    itemBuilder: (context, index) {
                      final report = data[index].data()
                          as Map<String, dynamic>;

                      return Card(
                        child: ListTile(
                          leading: const Icon(
                            Icons.inventory_2,
                            color: Colors.indigo,
                          ),
                          title: Text(report['item'] ?? ''),
                          subtitle: Text(
                            report['location'] ?? '',
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
```

### EXECUTION COMMAND

1. Create a Firebase project in Firebase Console.
2. Connect the Flutter application to the Firebase project and configure Firebase for the Android app.
3. Enable Cloud Firestore and configure its security rules.
4. Add the required packages:

```bash
flutter pub add firebase_core cloud_firestore
```

5. Run the application:

```bash
flutter pub get
flutter run
```

### OUTPUT
![alt text](image-2.png)

- The application displays two text fields: **Item name** and **Found/Lost location**.
- Enter the item name and location.
- Click the **Save Report** button.
- The report is stored in Firebase Cloud Firestore.
- Saved reports are displayed under **Saved Campus Reports**.
- New reports appear automatically using the Firestore stream.

### RESULT

Thus, a Flutter mobile application using Firebase Cloud Firestore was successfully developed to store, retrieve and display campus lost-and-found reports.