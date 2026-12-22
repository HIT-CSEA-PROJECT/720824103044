# CampusPulse – Week 8 Progress

## Focus: Firebase Claim Storage, Owner Authentication and Secure Verification

Week 8 replaces the temporary in-memory claim list from Week 7 with Firebase Cloud Firestore. A signed-in student can submit an ownership claim against an open item report. The item reporter can view requests for their own reports and approve or reject pending requests.

## Implemented
- Firestore-backed claim repository (`claims` collection).
- Claim submission with item ID and ownership evidence.
- Validation for missing reports, closed reports, self-claims and duplicate pending claims.
- Live streams for the signed-in student's claims and claims on their own items.
- Owner-only approve/reject actions.
- Firestore rules restricting claim creation, reading and review to authenticated parties.
- New item reports include the reporting user's Firebase UID as `ownerUid` in the public item document. This is an identifier, not contact information, and is used by rules to authorize owner review.

## Firebase setup
1. Configure the app with your own Firebase project.
2. Enable Firebase Authentication (Email/Password).
3. Create/enable Cloud Firestore.
4. Deploy the updated `firestore.rules` from this project.
5. Create a composite index if Firestore requests one for the `claims` queries (claimantUid + createdAt, ownerUid + createdAt).
6. Create new item reports after deploying the update. Older item documents without `ownerUid` cannot receive claims through this implementation.

## Security notes
- Claimants can read their own claim records.
- Item reporters can read and review claims addressed to their own item reports.
- Only the item reporter can change a pending claim to `approved` or `rejected`.
- Claim records cannot be deleted by clients.
- Approval records the decision; it does not yet automatically close the item or transfer it to the claimant. That workflow can be added in a later week.

## Validation
The source was updated from the Week 7 archive. A Flutter/Android build and live Firebase security-rule test were not run in this environment. Run `flutter pub get`, `flutter analyze`, and test with two separate Firebase accounts before submission.
