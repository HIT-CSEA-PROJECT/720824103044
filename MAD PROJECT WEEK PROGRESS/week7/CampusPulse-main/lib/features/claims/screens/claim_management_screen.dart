import 'package:material_ui/material_ui.dart';

class ClaimManagementScreen extends StatefulWidget {
  const ClaimManagementScreen({super.key});

  @override
  State<ClaimManagementScreen> createState() => _ClaimManagementScreenState();
}

class _ClaimManagementScreenState extends State<ClaimManagementScreen> {
  final _itemIdController = TextEditingController();
  final _detailsController = TextEditingController();
  final List<_ClaimRequest> _requests = [];

  @override
  void dispose() {
    _itemIdController.dispose();
    _detailsController.dispose();
    super.dispose();
  }

  void _submitRequest() {
    final itemId = _itemIdController.text.trim();
    final details = _detailsController.text.trim();
    if (itemId.isEmpty || details.length < 10) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Enter the item ID and at least 10 characters of proof.'),
        ),
      );
      return;
    }
    setState(() {
      _requests.insert(
        0,
        _ClaimRequest(
          itemId: itemId,
          details: details,
          submittedAt: DateTime.now(),
        ),
      );
      _itemIdController.clear();
      _detailsController.clear();
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Demo claim request submitted.')),
    );
  }

  void _updateStatus(_ClaimRequest request, String status) {
    setState(() => request.status = status);
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Claim management')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(children: [
                    Icon(Icons.verified_user_outlined, color: colors.primary),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text('Request an item claim',
                          style: Theme.of(context).textTheme.titleMedium
                              ?.copyWith(fontWeight: FontWeight.w700)),
                    ),
                  ]),
                  const SizedBox(height: 8),
                  Text(
                    'Provide the report ID and details that can help establish ownership.',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _itemIdController,
                    decoration: const InputDecoration(
                      labelText: 'Item report ID',
                      hintText: 'Enter the ID from the item report',
                      prefixIcon: Icon(Icons.qr_code_2_rounded),
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _detailsController,
                    minLines: 3,
                    maxLines: 5,
                    decoration: const InputDecoration(
                      labelText: 'Ownership proof / identifying details',
                      hintText: 'Describe unique features or proof of ownership',
                      alignLabelWithHint: true,
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: _submitRequest,
                      icon: const Icon(Icons.send_rounded),
                      label: const Text('Submit claim request'),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 22),
          Text('Owner review queue',
              style: Theme.of(context).textTheme.titleLarge
                  ?.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          if (_requests.isEmpty)
            const Card(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Column(children: [
                  Icon(Icons.fact_check_outlined, size: 38),
                  SizedBox(height: 10),
                  Text('No demo claim requests yet',
                      style: TextStyle(fontWeight: FontWeight.w600)),
                  SizedBox(height: 4),
                  Text('Submitted requests will appear here for review.',
                      textAlign: TextAlign.center),
                ]),
              ),
            )
          else
            ..._requests.map((request) => Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(children: [
                          Expanded(
                            child: Text('Item: ${request.itemId}',
                                style: const TextStyle(fontWeight: FontWeight.w700)),
                          ),
                          Chip(label: Text(request.status)),
                        ]),
                        const SizedBox(height: 6),
                        Text(request.details),
                        const SizedBox(height: 12),
                        if (request.status == 'Pending')
                          Wrap(spacing: 8, children: [
                            FilledButton.tonalIcon(
                              onPressed: () => _updateStatus(request, 'Approved'),
                              icon: const Icon(Icons.check_circle_outline),
                              label: const Text('Approve'),
                            ),
                            OutlinedButton.icon(
                              onPressed: () => _updateStatus(request, 'Rejected'),
                              icon: const Icon(Icons.close_rounded),
                              label: const Text('Reject'),
                            ),
                          ]),
                      ],
                    ),
                  ),
                )),
          const SizedBox(height: 12),
          const Card(
            child: Padding(
              padding: EdgeInsets.all(14),
              child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Icon(Icons.info_outline_rounded),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Week 7 prototype: claim requests and review decisions are held in app memory only. They are cleared when the screen or app is restarted. Firebase persistence, authenticated owner-only approval, and secure claimant contact are not enabled.',
                  ),
                ),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}

class _ClaimRequest {
  _ClaimRequest({required this.itemId, required this.details, required this.submittedAt});

  final String itemId;
  final String details;
  final DateTime submittedAt;
  String status = 'Pending';
}
