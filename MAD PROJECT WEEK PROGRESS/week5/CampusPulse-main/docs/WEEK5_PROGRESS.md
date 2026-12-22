# Week 5 Progress – QR-Based Item Recovery

## Objective
Extend the CampusPulse Lost & Found workflow with a dedicated QR recovery page so a report owner can display a QR code that opens the public report page.

## Implemented in this snapshot
- Added a dedicated Item Recovery QR screen.
- Generated a QR code from the report's public URL using the existing `qr_flutter` dependency.
- Displayed the item name, report type, category, and public link alongside the QR code.
- Added a copy-recovery-link action.
- Kept private contact preferences and identifying details out of the QR payload.
- Connected the QR action in **My Reports** to the new recovery screen.
- Reused the existing `PublicReportLink` URL builder and Firebase project configuration.

## Recovery workflow
1. A signed-in user opens **My Reports**.
2. The user selects the QR icon on an item report.
3. CampusPulse displays the item's recovery QR code.
4. A finder scans the QR code using the phone camera or a QR reader.
5. The QR opens the hosted public report page, where the finder can view public item information.

## Configuration and limitations
- The project must be connected to the correct Firebase project.
- The public report page (`public/report.html`) must be deployed and configured before external QR scans can open the report.
- This week adds QR generation and link sharing. In-app camera scanning and a verified owner/finder handover workflow are not included.
- Firebase configuration files and credentials are not included in this archive.

## Verification
Source files and route integration were reviewed. A Flutter build was not run in this environment; run `flutter pub get`, `flutter analyze`, and `flutter test` on the development machine before submission.
