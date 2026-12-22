# CampusPulse – Week 9 Progress

## Focus: Notifications and Claim Recovery Updates

### Implemented
- Added a Firestore-backed in-app notifications feed in Claim Management.
- Notify the item reporter when a new claim request is submitted.
- Notify the claimant when the item reporter approves or rejects a claim.
- Display the latest notifications with unread/read visual states.
- Allow recipients to mark notifications as read.
- Added Firestore rules so users can read and mark only their own notifications, and notification creation is limited to participants in the referenced claim.

### Files updated
- `lib/features/claims/services/claim_repository.dart`
- `lib/features/claims/screens/claim_management_screen.dart`
- `firestore.rules`

### Setup and testing
1. Deploy the updated `firestore.rules` to the Firebase project.
2. Ensure the required Firestore composite indexes are created if Firebase prompts for them.
3. Sign in with two test accounts.
4. Submit a claim from the claimant account and confirm the item reporter receives an in-app notification.
5. Approve or reject the claim from the reporter account and confirm the claimant receives the status notification.
6. Mark a notification as read and confirm its unread indicator changes.

### Scope note
These are **in-app Firestore notifications**, not operating-system push notifications. Push notifications require Firebase Cloud Messaging and a trusted server-side sender (for example, Cloud Functions); they are not included in this week.

### Validation
The source changes are included in this archive. A live Firebase deployment and Android build have not been performed in this environment.
