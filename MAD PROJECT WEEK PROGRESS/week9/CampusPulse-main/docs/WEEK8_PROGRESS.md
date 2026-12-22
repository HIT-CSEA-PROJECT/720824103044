# Week 8 – Firebase Claim Management

### Objective
Connect the item claim workflow to Firebase and ensure only the item reporter can review claims.

### Work completed
1. Added `ClaimRepository` for Firestore operations.
2. Stored claim requests in the `claims` collection.
3. Captured claimant UID, claimant email, item ID, item name, owner UID, proof details and timestamps.
4. Added validation for invalid item IDs, closed items, self-claims and duplicate pending claims.
5. Added live views for submitted claims and owner review requests.
6. Implemented approve and reject status updates.
7. Updated Firestore rules to protect claim creation, reads and review actions.
8. Added `ownerUid` to new public item reports for authorization checks.

### Outcome
Claim requests are designed to persist in Firestore and remain visible across app sessions. Review actions are restricted to the authenticated reporter of the item.

### Pending verification
- Configure the Firebase project and deploy Firestore rules.
- Create the required Firestore composite indexes if prompted.
- Test with separate claimant and item-owner accounts.
- Run Flutter analysis and Android build on the development machine.
