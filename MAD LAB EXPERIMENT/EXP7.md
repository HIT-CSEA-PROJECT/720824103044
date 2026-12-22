# EXP NO: 7

# DEVELOP A NATIVE APPLICATION THAT USES GPS LOCATION INFORMATION

## AIM

To develop a Flutter mobile application that obtains and displays the device's current geographic location using GPS and location services.

## ALGORITHM

1. Launch the Flutter application.
2. Display the CampusPulse GPS screen.
3. Check whether device location services are enabled.
4. Check the application's location permission.
5. Request location permission if it has not been granted.
6. Verify that location permission is available.
7. Obtain the current geographic position using `Geolocator.getCurrentPosition()`.
8. Retrieve latitude, longitude and accuracy values.
9. Display the location information on the screen.
10. Display an appropriate error message if location access fails.

## SOFTWARE REQUIREMENT

- Flutter SDK
- Dart SDK
- Android Studio / VS Code
- `geolocator` package
- Android emulator or GPS-enabled Android device
- Internet connection

## PROGRAM

**File: `lib/main.dart`**

```dart
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';

void main() => runApp(const GpsDemo());

class GpsDemo extends StatelessWidget {
  const GpsDemo({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        home: const LocationPage(),
      );
}

class LocationPage extends StatefulWidget {
  const LocationPage({super.key});

  @override
  State<LocationPage> createState() => _LocationPageState();
}

class _LocationPageState extends State<LocationPage> {
  String output = 'Tap the button to obtain GPS location.';
  bool loading = false;

  Future<void> getLocation() async {
    setState(() => loading = true);

    try {
      var enabled = await Geolocator.isLocationServiceEnabled();

      if (!enabled) {
        setState(() {
          output = 'Enable device location services.';
          loading = false;
        });
        return;
      }

      var permission = await Geolocator.checkPermission();

      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        setState(() {
          output = 'Location permission not granted.';
          loading = false;
        });
        return;
      }

      final position = await Geolocator.getCurrentPosition();

      if (!mounted) return;

      setState(() {
        output =
            'Latitude: ${position.latitude.toStringAsFixed(6)}\n'
            'Longitude: ${position.longitude.toStringAsFixed(6)}\n'
            'Accuracy: ${position.accuracy.toStringAsFixed(1)} m';

        loading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        output = 'Unable to get location: $e';
        loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          title: const Text('CampusPulse GPS'),
        ),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.location_on,
                  size: 70,
                  color: Colors.red,
                ),
                const SizedBox(height: 20),
                Text(
                  output,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
                FilledButton(
                  onPressed: loading ? null : getLocation,
                  child: Text(
                    loading
                        ? 'Getting location...'
                        : 'Get current location',
                  ),
                ),
              ],
            ),
          ),
        ),
      );
}
```

## EXECUTION COMMAND

Install the Geolocator package:

```bash
flutter pub add geolocator
```

Run the application:

```bash
flutter pub get
flutter run
```

**Android permission:** Add these permissions inside the `android/app/src/main/AndroidManifest.xml` file, before the `application` tag:

```xml
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION"/>
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION"/>
```

## OUTPUT

![alt text](image-6.png)

1. The application displays the CampusPulse GPS screen.
2. Click the **Get current location** button.
3. The application checks GPS services and location permission.
4. The current location details are displayed:

- Latitude
- Longitude
- Accuracy in metres

5. If location access fails, an appropriate error message is displayed.

## RESULT

Thus, a Flutter mobile application using the Geolocator package was successfully developed to obtain and display the device's current geographic location, including latitude, longitude and accuracy.
