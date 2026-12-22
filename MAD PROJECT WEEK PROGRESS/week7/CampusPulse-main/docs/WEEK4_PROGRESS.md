# CampusPulse – Week 4 Progress

## Focus: Lost and Found Item Reporting Module

### Work included in this snapshot

- Added separate lost-item and found-item reporting flows.
- Created a reusable item report form for both report types.
- Added item name, category, description, date, and campus location fields.
- Added validation for required fields and item-name length.
- Added optional gallery photo selection.
- Added contact preference and optional identifying details.
- Created an item report draft model to pass validated form data to the submission flow.
- Added Firebase-backed report persistence through the item report repository.
- Separated public item information from private user report/contact information.
- Added report listing and match-suggestion screens in the project.

## Main source files

- `lib/features/lost_items/screens/item_report_form_screen.dart`
- `lib/features/lost_items/screens/my_reports_screen.dart`
- `lib/features/lost_items/screens/matches_screen.dart`
- `lib/features/lost_items/services/item_report_repository.dart`
- `lib/features/lost_items/services/firebase_item_report_repository.dart`
- `lib/features/lost_items/services/item_report_firestore_mapper.dart`
- `lib/models/item_report_draft.dart`
- `lib/models/item_report_record.dart`

## Firebase and setup notes

The app uses compile-time Firebase configuration. Add your own Firebase project values when running the app; no private Firebase project credentials are included in this archive. Deploy the Firestore rules, Storage rules, and indexes from the project before testing cloud report submission and photo uploads.

## Suggested verification

1. Sign in with a test account.
2. Open the lost-item form and submit valid details.
3. Repeat with the found-item form.
4. Try submitting with required fields missing and confirm validation appears.
5. Attach a gallery image and verify upload after Firebase is configured.
6. Open My Reports and check the signed-in user's reports.
7. Review Firestore to confirm private contact details are not stored in the public item document.

## Current scope / limitations

This snapshot includes the lost/found reporting and related report-listing/match functionality present in the supplied project. Firebase operations require the project-specific setup described in the root `README.md`. QR-based claim/recovery, notifications, and administrator workflows are listed as later-phase work in the project documentation.
