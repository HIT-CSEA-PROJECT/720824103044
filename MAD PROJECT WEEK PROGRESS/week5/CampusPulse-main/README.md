# CampusPulse – Week 5 Submission

**Mobile Application Development | Weekly Progress: Week 5**

Week 5 extends the existing CampusPulse Flutter project with a dedicated QR-based item recovery screen.

## Week 5 changes
- QR code generation for an individual item report.
- Dedicated recovery QR screen accessible from My Reports.
- Public report link display and copy action.
- Public-only QR payload; private contact and identifying details are not embedded.
- Recovery workflow and deployment notes documented in `docs/WEEK5_PROGRESS.md`.

## Project setup
The Flutter source is in `CampusPulse-main/`. Configure the Firebase project and deploy the public report page before testing QR links on another device. Refer to `CampusPulse-main/README.md` for setup instructions.

## Validation
This is a source snapshot. Run `flutter pub get`, `flutter analyze`, and `flutter test` locally. A successful Android build has not been verified in this environment.
![alt text](<Gemini_Generated_Image (7).png>)