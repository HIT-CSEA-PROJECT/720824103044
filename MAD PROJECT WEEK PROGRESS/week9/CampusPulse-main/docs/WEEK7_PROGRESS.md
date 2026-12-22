# CampusPulse – Week 7 Progress

## Focus
Item Claim Management and Owner Verification (UI prototype)

## Implemented
- Added a Claim Management screen to the Flutter application.
- Added a claim request form with item report ID and ownership-identifying details.
- Added basic input validation before submitting a request.
- Added an in-app owner review queue for submitted demo requests.
- Added Approve and Reject actions with visible status updates.
- Added navigation to Claim Management from the dashboard.
- Added a prototype notice describing current data persistence and security limitations.

## Current limitation
Week 7 is a front-end workflow prototype. Claim requests and review decisions are stored only in screen memory and are not written to Firebase. Owner identity checks, authorization rules, durable claim history, and private claimant-owner messaging must be implemented before using this workflow with real users.

## Run
1. Extract the project.
2. Run `flutter pub get`.
3. Run `flutter run` on an Android device or emulator.
4. Open **Claim management** from the dashboard.
5. Enter an item report ID and at least 10 characters of identifying details, then test the Approve and Reject actions.
