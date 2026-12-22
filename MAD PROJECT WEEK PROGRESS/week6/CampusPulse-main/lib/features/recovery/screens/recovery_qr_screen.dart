import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../../models/item_report_record.dart';
import '../../lost_items/services/public_report_link.dart';

class RecoveryQrScreen extends StatelessWidget {
  const RecoveryQrScreen({required this.report, super.key});

  final ItemReportRecord report;

  Uri get _reportLink {
    final options = Firebase.app().options;
    const baseUrl = String.fromEnvironment('FIREBASE_PUBLIC_REPORT_BASE_URL');
    const publicApiKey = String.fromEnvironment('FIREBASE_PUBLIC_REPORT_API_KEY');
    return PublicReportLink.forReport(
      reportId: report.id,
      projectId: options.projectId,
      apiKey: publicApiKey.isEmpty ? options.apiKey : publicApiKey,
      publicReportBaseUrl: baseUrl.isEmpty ? null : baseUrl,
    );
  }

  Future<void> _copyLink(BuildContext context) async {
    await Clipboard.setData(ClipboardData(text: _reportLink.toString()));
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Recovery link copied to clipboard.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final link = _reportLink;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Item recovery QR')),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Icon(Icons.qr_code_2_rounded, size: 42, color: colorScheme.primary),
                  const SizedBox(height: 12),
                  Text(
                    'Help this item find its owner',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Show this QR code to someone who finds the item. Scanning it opens the public report page.',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: colorScheme.onSurfaceVariant),
                  ),
                  const SizedBox(height: 24),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        children: [
                          Text(report.name, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700)),
                          const SizedBox(height: 6),
                          Text('${report.type.label} · ${report.category}'),
                          const SizedBox(height: 20),
                          Container(
                            padding: const EdgeInsets.all(12),
                            color: Colors.white,
                            child: QrImageView(
                              data: link.toString(),
                              version: QrVersions.auto,
                              size: 230,
                              backgroundColor: Colors.white,
                              errorCorrectionLevel: QrErrorCorrectLevel.M,
                            ),
                          ),
                          const SizedBox(height: 16),
                          SelectableText(link.toString(), textAlign: TextAlign.center, style: Theme.of(context).textTheme.bodySmall),
                          const SizedBox(height: 16),
                          FilledButton.icon(
                            onPressed: () => _copyLink(context),
                            icon: const Icon(Icons.copy_rounded),
                            label: const Text('Copy recovery link'),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const ListTile(
                    leading: Icon(Icons.shield_outlined),
                    title: Text('Your private information stays private'),
                    subtitle: Text('The QR code contains a public report link only. Private contact details and identifying answers are not embedded in the QR code.'),
                    contentPadding: EdgeInsets.zero,
                  ),
                  const ListTile(
                    leading: Icon(Icons.info_outline_rounded),
                    title: Text('Before using this feature'),
                    subtitle: Text('Deploy the public report page and configure its Firebase project settings so that the link can be opened by other devices.'),
                    contentPadding: EdgeInsets.zero,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
