# CampusPulse – Week 6 Submission

**Mobile Application Development | Weekly Progress: Week 6**

Week 6 extends the Week 5 CampusPulse Flutter project with an in-app QR scanner.

## Week 6 changes
- Camera-based QR scanning screen.
- Dashboard navigation to the scanner.
- Validation of HTTPS Firebase-hosted public report links.
- Open supported report links in the external browser.
- Flashlight, scan-again, and copy scanned content actions.
- Android camera permission.

See `docs/WEEK6_PROGRESS.md` for the objective, workflow, scope, and validation steps.

## Setup
From `CampusPulse-main/`, run:

```bash
flutter pub get
flutter run
```

Configure the Firebase project and deploy the public report page as described in the project setup documentation before testing end-to-end recovery links.

## Validation note
This is a source snapshot. Run `flutter analyze`, `flutter test`, and test camera permission/scanning on a physical Android device. A successful build has not been verified in this environment.


## Week 8 – Firebase Claim Management

See [README_WEEK8.md](README_WEEK8.md) for the Firestore-backed claim request workflow, owner review controls, security rules and Firebase setup notes.
