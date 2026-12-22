# Week 10 – Final Integration and Quality Assurance

## Objective
Prepare the CampusPulse mobile application for final demonstration and submission by reviewing module integration, documenting test procedures and identifying remaining release checks.

## Progress
- Consolidated the authentication, dashboard, lost/found reporting, matching, QR recovery, claims and notification modules in one project snapshot.
- Reviewed the shared application theme and reusable loading, empty and error-state components.
- Preserved automated tests for widget flows, public QR report links and item-match ranking.
- Added a manual QA checklist for core student and item-owner journeys.
- Documented Flutter validation and Android release build commands.
- Recorded Firebase and physical-device checks that must be completed before claiming release readiness.

## Test plan
| Area | Test activity | Expected result |
|---|---|---|
| Authentication | Register, sign in, sign out and request password reset | Correct validation and Firebase response |
| Reporting | Submit lost and found reports | Valid report is saved and displayed in My Reports |
| Matching | Compare opposite-type reports | Relevant possible matches are ranked and displayed |
| QR recovery | Generate and scan an item QR code | Public report lookup opens without exposing private owner details |
| Claims | Submit, approve and reject a claim using separate accounts | Claim status is updated for the relevant participants |
| Notifications | Receive and mark claim notifications as read | Recipient sees the correct in-app notification state |
| UI states | Exercise loading, empty and error cases | Clear feedback is shown without a blank screen |

## Commands for local verification
```bash
flutter pub get
flutter analyze
flutter test
flutter run
```

## Pending verification
The above test plan is a checklist, not a record of passed tests. Run it locally with the configured Firebase project and a physical Android device. The current working environment did not have the Flutter SDK available, so no Week 10 build or test pass is claimed.

## Deliverable
A consolidated CampusPulse source snapshot with Week 10 progress documentation and a final QA checklist.
