# CampusPulse – Week 6 Progress

**Mobile Application Development | Weekly Progress: Week 6**

## Objective
Add an in-app camera QR scanner to help a campus user open the public item report associated with a CampusPulse recovery QR code.

## Week 6 implementation
- Added a camera-based QR scanner screen using `mobile_scanner`.
- Added a dashboard action to open the scanner.
- Added QR-only detection and duplicate scan suppression.
- Added HTTPS and host validation before opening a scanned report URL.
- Added an external-browser action for supported public report links.
- Added flashlight toggle, scan-again, and copy-scanned-content actions.
- Added Android camera permission.

## User flow
1. Open CampusPulse and sign in.
2. Select **Scan recovery QR** on the dashboard.
3. Allow camera permission and scan an item QR code.
4. The app checks that the scanned value is an HTTPS link on a supported Firebase Hosting domain.
5. Select **Open public item report** to view the public report page in the browser.

## Scope and limitations
- This week implements QR scanning and public report link opening.
- The scanner does not itself verify ownership, approve a claim, or expose private contact details.
- Actual report availability depends on deploying the public report page and configuring the correct Firebase project.
- Camera permission and scanning should be tested on a physical Android device.

## Dependencies added
- `mobile_scanner`
- `url_launcher`

## Validation
Run these commands in the project directory:

```bash
flutter pub get
flutter analyze
flutter test
flutter run
```

A successful build and device-camera test have not been performed as part of this archive preparation.
