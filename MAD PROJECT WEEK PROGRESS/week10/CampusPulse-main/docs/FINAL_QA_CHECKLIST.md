# CampusPulse – Final QA Checklist

Use this checklist during local testing. Mark an item complete only after observing the result.

## Setup
- [ ] `flutter pub get` completes successfully.
- [ ] Firebase app configuration matches the intended project.
- [ ] Firestore and Storage rules are deployed and reviewed.
- [ ] App launches on the target Android device.

## Authentication
- [ ] Empty and invalid login fields show useful validation.
- [ ] Valid test account can sign in.
- [ ] New test account can register.
- [ ] Password reset flow is received and completed.
- [ ] Sign out returns to the authentication screen.

## Lost and found reports
- [ ] Lost report can be submitted.
- [ ] Found report can be submitted.
- [ ] Required fields are validated.
- [ ] Optional image selection and upload work.
- [ ] My Reports displays the signed-in user's reports.
- [ ] Matching results show only opposite report types and sensible ranking.

## QR recovery
- [ ] QR code is generated for a report.
- [ ] Camera permission is requested appropriately.
- [ ] QR scanner reads a valid CampusPulse code.
- [ ] Invalid or unrelated QR content is handled safely.
- [ ] Public report view does not reveal private contact or identifying details.

## Claims and notifications
- [ ] Claimant can submit a claim for a report.
- [ ] Reporter can review the claim.
- [ ] Reporter can approve or reject the claim.
- [ ] Claimant sees the updated status.
- [ ] Correct users receive in-app notifications.
- [ ] Recipient can mark a notification as read.
- [ ] Two-account testing confirms users cannot access another user's private records.

## Final checks
- [ ] `flutter analyze` completes without unresolved issues.
- [ ] `flutter test` passes.
- [ ] App is tested on a physical Android device.
- [ ] Android release APK is generated and installed successfully.
- [ ] Known limitations are disclosed in the project report/demo.
