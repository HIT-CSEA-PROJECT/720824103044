import 'package:material_ui/material_ui.dart';

import '../services/claim_repository.dart';

class ClaimManagementScreen extends StatefulWidget {
  const ClaimManagementScreen({super.key, this.repository});
  final ClaimRepository? repository;

  @override
  State<ClaimManagementScreen> createState() => _ClaimManagementScreenState();
}

class _ClaimManagementScreenState extends State<ClaimManagementScreen> {
  final _itemIdController = TextEditingController();
  final _detailsController = TextEditingController();
  late final ClaimRepository _repository;
  bool _submitting = false;

  @override
  void initState() {
    super.initState();
    _repository = widget.repository ?? ClaimRepository();
  }

  @override
  void dispose() {
    _itemIdController.dispose();
    _detailsController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final itemId = _itemIdController.text.trim();
    final details = _detailsController.text.trim();
    if (itemId.isEmpty || details.length < 10) {
      _message('Enter an item report ID and at least 10 characters of ownership proof.');
      return;
    }
    setState(() => _submitting = true);
    try {
      await _repository.submit(itemId: itemId, details: details);
      _itemIdController.clear();
      _detailsController.clear();
      _message('Claim request submitted to the item reporter.');
    } catch (error) {
      _message(error.toString().replaceFirst('Bad state: ', ''));
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  Future<void> _review(ClaimRecord claim, bool approve) async {
    try {
      await _repository.review(claim, approve: approve);
      _message(approve ? 'Claim approved.' : 'Claim rejected.');
    } catch (error) {
      _message(error.toString().replaceFirst('Bad state: ', ''));
    }
  }

  void _message(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Claim management')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _notificationsSection(),
          const SizedBox(height: 18),
          Card(child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Request an item claim', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              const Text('Enter the item report ID and explain details that can establish ownership.'),
              const SizedBox(height: 16),
              TextField(controller: _itemIdController, decoration: const InputDecoration(labelText: 'Item report ID', prefixIcon: Icon(Icons.qr_code_2), border: OutlineInputBorder())),
              const SizedBox(height: 12),
              TextField(controller: _detailsController, minLines: 3, maxLines: 5, decoration: const InputDecoration(labelText: 'Ownership proof / identifying details', alignLabelWithHint: true, border: OutlineInputBorder())),
              const SizedBox(height: 14),
              SizedBox(width: double.infinity, child: FilledButton.icon(onPressed: _submitting ? null : _submit, icon: _submitting ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2)) : const Icon(Icons.send), label: Text(_submitting ? 'Submitting...' : 'Submit claim request'))),
            ]),
          )),
          const SizedBox(height: 22),
          Text('My claim requests', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          _claimStream(_repository.watchMyClaims(), ownerView: false),
          const SizedBox(height: 22),
          Text('Requests for my items', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          _claimStream(_repository.watchOwnerClaims(), ownerView: true),
        ],
      ),
    );
  }


  Widget _notificationsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Notifications', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        StreamBuilder<List<Map<String, dynamic>>>(
          stream: _repository.watchNotifications(),
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return const Card(child: Padding(padding: EdgeInsets.all(14), child: Text('Notifications are unavailable. Check Firestore rules and indexes.')));
            }
            if (!snapshot.hasData) {
              return const Card(child: Padding(padding: EdgeInsets.all(14), child: Center(child: CircularProgressIndicator())));
            }
            final notifications = snapshot.data!;
            if (notifications.isEmpty) {
              return const Card(child: Padding(padding: EdgeInsets.all(14), child: Text('You are all caught up. New claim updates will appear here.')));
            }
            return Column(children: notifications.map((notification) {
              final isRead = notification['read'] == true;
              final id = notification['id'] as String;
              return Card(
                child: ListTile(
                  leading: Icon(isRead ? Icons.notifications_none : Icons.notifications_active, color: isRead ? null : Theme.of(context).colorScheme.primary),
                  title: Text(notification['title'] as String? ?? 'CampusPulse update', style: TextStyle(fontWeight: isRead ? FontWeight.normal : FontWeight.bold)),
                  subtitle: Text(notification['body'] as String? ?? ''),
                  trailing: isRead ? const Icon(Icons.check, size: 18) : TextButton(onPressed: () async {
                    try { await _repository.markNotificationRead(id); } catch (error) { _message(error.toString()); }
                  }, child: const Text('Mark read')),
                ),
              );
            }).toList());
          },
        ),
      ],
    );
  }

  Widget _claimStream(Stream<List<ClaimRecord>> stream, {required bool ownerView}) {
    return StreamBuilder<List<ClaimRecord>>(
      stream: stream,
      builder: (context, snapshot) {
        if (snapshot.hasError) return Card(child: Padding(padding: const EdgeInsets.all(16), child: Text('Unable to load claims. Check Firebase configuration, indexes and security rules.
${snapshot.error}')));
        if (snapshot.connectionState == ConnectionState.waiting) return const Card(child: Padding(padding: EdgeInsets.all(20), child: Center(child: CircularProgressIndicator())));
        final claims = snapshot.data ?? [];
        if (claims.isEmpty) return Card(child: Padding(padding: const EdgeInsets.all(20), child: Text(ownerView ? 'No one has requested your reported items.' : 'You have not submitted any claims yet.')));
        return Column(children: claims.map((claim) => Card(
          margin: const EdgeInsets.only(bottom: 10),
          child: Padding(padding: const EdgeInsets.all(14), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [Expanded(child: Text(claim.itemName, style: const TextStyle(fontWeight: FontWeight.bold))), Chip(label: Text(claim.status.toUpperCase()))]),
            Text('Report ID: ${claim.itemId}'),
            if (ownerView && claim.claimantEmail.isNotEmpty) Text('Claimant: ${claim.claimantEmail}'),
            const SizedBox(height: 8),
            Text(claim.details),
            if (claim.createdAt != null) Padding(padding: const EdgeInsets.only(top: 6), child: Text('Submitted: ${claim.createdAt}', style: Theme.of(context).textTheme.bodySmall)),
            if (ownerView && claim.status == 'pending') Padding(padding: const EdgeInsets.only(top: 12), child: Wrap(spacing: 8, children: [
              FilledButton.tonalIcon(onPressed: () => _review(claim, true), icon: const Icon(Icons.check), label: const Text('Approve')),
              OutlinedButton.icon(onPressed: () => _review(claim, false), icon: const Icon(Icons.close), label: const Text('Reject')),
            ])),
          ])),
        )).toList()),
      },
    );
  }
}
