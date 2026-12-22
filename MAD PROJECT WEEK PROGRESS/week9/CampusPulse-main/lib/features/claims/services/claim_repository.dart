import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';

class ClaimRecord {
  const ClaimRecord({
    required this.id,
    required this.itemId,
    required this.itemName,
    required this.claimantUid,
    required this.claimantEmail,
    required this.ownerUid,
    required this.details,
    required this.status,
    required this.createdAt,
  });

  final String id;
  final String itemId;
  final String itemName;
  final String claimantUid;
  final String claimantEmail;
  final String ownerUid;
  final String details;
  final String status;
  final DateTime? createdAt;

  factory ClaimRecord.fromMap(String id, Map<String, dynamic> data) {
    return ClaimRecord(
      id: id,
      itemId: data['itemId'] as String? ?? '',
      itemName: data['itemName'] as String? ?? 'Campus item',
      claimantUid: data['claimantUid'] as String? ?? '',
      claimantEmail: data['claimantEmail'] as String? ?? '',
      ownerUid: data['ownerUid'] as String? ?? '',
      details: data['details'] as String? ?? '',
      status: data['status'] as String? ?? 'pending',
      createdAt: (data['createdAt'] as Timestamp?)?.toDate(),
    );
  }
}

class ClaimRepository {
  ClaimRepository({FirebaseFirestore? firestore, FirebaseAuth? auth})
      : _firestore = firestore ?? FirebaseFirestore.instance,
        _auth = auth ?? FirebaseAuth.instance;

  final FirebaseFirestore _firestore;
  final FirebaseAuth _auth;
  CollectionReference<Map<String, dynamic>> get _claims =>
      _firestore.collection('claims');
  CollectionReference<Map<String, dynamic>> get _notifications =>
      _firestore.collection('notifications');

  String get _uid {
    if (Firebase.apps.isEmpty || _auth.currentUser == null) {
      throw StateError('Sign in and configure Firebase before managing claims.');
    }
    return _auth.currentUser!.uid;
  }

  Future<void> submit({required String itemId, required String details}) async {
    final uid = _uid;
    final itemRef = _firestore.collection('items').doc(itemId.trim());
    final item = await itemRef.get();
    if (!item.exists) throw StateError('No item report was found for this ID.');
    final data = item.data()!;
    if ((data['status'] as String? ?? 'closed') != 'open') {
      throw StateError('This item is no longer open for claims.');
    }
    final ownerUid = data['ownerUid'] as String?;
    if (ownerUid == null || ownerUid.isEmpty) {
      throw StateError('This older item report does not support online claims yet.');
    }
    if (ownerUid == uid) throw StateError('You cannot claim an item you reported.');
    final duplicate = await _claims
        .where('itemId', isEqualTo: itemId.trim())
        .where('claimantUid', isEqualTo: uid)
        .where('status', isEqualTo: 'pending')
        .limit(1).get();
    if (duplicate.docs.isNotEmpty) {
      throw StateError('You already have a pending claim for this item.');
    }
    final itemName = data['name'] as String? ?? 'Campus item';
    final claimRef = await _claims.add({
      'itemId': itemId.trim(),
      'itemName': itemName,
      'claimantUid': uid,
      'claimantEmail': _auth.currentUser?.email ?? '',
      'ownerUid': ownerUid,
      'details': details.trim(),
      'status': 'pending',
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    });
    await _notifications.add({
      'recipientUid': ownerUid,
      'actorUid': uid,
      'title': 'New item claim request',
      'body': 'Someone submitted a claim for $itemName.',
      'type': 'claim_submitted',
      'claimId': claimRef.id,
      'itemId': itemId.trim(),
      'read': false,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  Stream<List<ClaimRecord>> watchMyClaims() => _claims
      .where('claimantUid', isEqualTo: _uid)
      .orderBy('createdAt', descending: true)
      .snapshots()
      .map((s) => s.docs.map((d) => ClaimRecord.fromMap(d.id, d.data())).toList());

  Stream<List<ClaimRecord>> watchOwnerClaims() => _claims
      .where('ownerUid', isEqualTo: _uid)
      .orderBy('createdAt', descending: true)
      .snapshots()
      .map((s) => s.docs.map((d) => ClaimRecord.fromMap(d.id, d.data())).toList());

  Future<void> review(ClaimRecord claim, {required bool approve}) async {
    if (claim.ownerUid != _uid) throw StateError('Only the item reporter can review this claim.');
    if (claim.status != 'pending') throw StateError('This claim has already been reviewed.');
    final newStatus = approve ? 'approved' : 'rejected';
    await _claims.doc(claim.id).update({
      'status': newStatus,
      'updatedAt': FieldValue.serverTimestamp(),
      'reviewedBy': _uid,
    });
    await _notifications.add({
      'recipientUid': claim.claimantUid,
      'actorUid': _uid,
      'title': approve ? 'Claim approved' : 'Claim not approved',
      'body': 'Your claim for ${claim.itemName} was $newStatus.',
      'type': 'claim_$newStatus',
      'claimId': claim.id,
      'itemId': claim.itemId,
      'read': false,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  Stream<List<Map<String, dynamic>>> watchNotifications() => _notifications
      .where('recipientUid', isEqualTo: _uid)
      .orderBy('createdAt', descending: true)
      .limit(30)
      .snapshots()
      .map((snapshot) => snapshot.docs
          .map((doc) => {'id': doc.id, ...doc.data()})
          .toList());

  Future<void> markNotificationRead(String notificationId) async {
    await _notifications.doc(notificationId).update({'read': true});
  }
}
