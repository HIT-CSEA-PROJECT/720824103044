import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:url_launcher/url_launcher.dart';

class QrScannerScreen extends StatefulWidget {
  const QrScannerScreen({super.key});

  @override
  State<QrScannerScreen> createState() => _QrScannerScreenState();
}

class _QrScannerScreenState extends State<QrScannerScreen> {
  final MobileScannerController _controller = MobileScannerController(
    detectionSpeed: DetectionSpeed.noDuplicates,
    formats: const [BarcodeFormat.qrCode],
  );
  String? _scannedLink;
  bool _handled = false;

  bool _isValidReportLink(String value) {
    final uri = Uri.tryParse(value);
    return uri != null &&
        uri.scheme == 'https' &&
        uri.host.isNotEmpty &&
        (uri.host.endsWith('.web.app') ||
            uri.host.endsWith('.firebaseapp.com') ||
            uri.host == 'firebasestorage.googleapis.com');
  }

  Future<void> _onDetect(BarcodeCapture capture) async {
    if (_handled) return;
    final value = capture.barcodes
        .map((barcode) => barcode.rawValue)
        .whereType<String>()
        .firstWhere((item) => item.isNotEmpty, orElse: () => '');
    if (value.isEmpty) return;

    setState(() {
      _handled = true;
      _scannedLink = value;
    });
    await _controller.stop();

    if (!mounted) return;
    if (!_isValidReportLink(value)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('This QR code is not a supported CampusPulse report link.')),
      );
    }
  }

  Future<void> _openReport() async {
    final value = _scannedLink;
    if (value == null || !_isValidReportLink(value)) return;
    final uri = Uri.parse(value);
    final opened = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!opened && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Unable to open the report link.')),
      );
    }
  }

  Future<void> _scanAgain() async {
    setState(() {
      _scannedLink = null;
      _handled = false;
    });
    await _controller.start();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final valid = _scannedLink != null && _isValidReportLink(_scannedLink!);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Scan recovery QR'),
        actions: [
          IconButton(
            tooltip: 'Toggle flashlight',
            onPressed: () => _controller.toggleTorch(),
            icon: const Icon(Icons.flashlight_on_outlined),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Text(
                'Scan a CampusPulse item QR code',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                'Place the QR code inside the frame to view the public item report.',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant),
              ),
              const SizedBox(height: 20),
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(24),
                  child: _scannedLink == null
                      ? MobileScanner(controller: _controller, onDetect: _onDetect)
                      : Center(
                          child: Icon(
                            valid ? Icons.qr_code_scanner_rounded : Icons.qr_code_2_rounded,
                            size: 88,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                        ),
                ),
              ),
              const SizedBox(height: 20),
              if (_scannedLink == null)
                const ListTile(
                  leading: Icon(Icons.center_focus_strong_rounded),
                  title: Text('Camera scanning is active'),
                  subtitle: Text('Allow camera access when prompted.'),
                )
              else ...[
                ListTile(
                  leading: Icon(valid ? Icons.verified_outlined : Icons.warning_amber_rounded),
                  title: Text(valid ? 'Report link detected' : 'Unsupported QR code'),
                  subtitle: SelectableText(_scannedLink!),
                ),
                if (valid)
                  FilledButton.icon(
                    onPressed: _openReport,
                    icon: const Icon(Icons.open_in_browser_rounded),
                    label: const Text('Open public item report'),
                  ),
                OutlinedButton.icon(
                  onPressed: _scanAgain,
                  icon: const Icon(Icons.refresh_rounded),
                  label: const Text('Scan another QR code'),
                ),
                TextButton.icon(
                  onPressed: () => Clipboard.setData(ClipboardData(text: _scannedLink!)),
                  icon: const Icon(Icons.copy_rounded),
                  label: const Text('Copy scanned content'),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
