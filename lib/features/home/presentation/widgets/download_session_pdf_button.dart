import 'package:flutter/material.dart';
import 'package:lume/core/localization/app_localizations.dart';
import 'package:lume/features/home/cubit/device_session_state.dart';
import 'package:lume/features/home/data/services/session_pdf_service.dart';

class DownloadSessionPdfButton extends StatefulWidget {
  const DownloadSessionPdfButton({
    super.key,
    required this.session,
    this.pdfService = const SessionPdfService(),
  });

  final DeviceSessionState session;
  final SessionPdfService pdfService;

  @override
  State<DownloadSessionPdfButton> createState() =>
      _DownloadSessionPdfButtonState();
}

class _DownloadSessionPdfButtonState extends State<DownloadSessionPdfButton> {
  bool _exporting = false;

  Future<void> _onPressed() async {
    if (_exporting) return;
    setState(() => _exporting = true);

    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);

    try {
      final result = await widget.pdfService.exportSessionPdf(widget.session);
      if (!mounted) return;
      final target = result.savedPath ?? result.filename;
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.pdfExportReady(target))),
      );
    } catch (error, stackTrace) {
      debugPrint('PDF export failed: $error\n$stackTrace');
      if (!mounted) return;
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.pdfExportFailed)),
      );
    } finally {
      if (mounted) {
        setState(() => _exporting = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return SizedBox(
      width: double.infinity,
      height: 48,
      child: FilledButton.icon(
        onPressed: _exporting ? null : _onPressed,
        icon: _exporting
            ? const SizedBox(
                width: 18,
                height: 18,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.white,
                ),
              )
            : const Icon(Icons.picture_as_pdf_outlined, size: 19),
        label: Text(_exporting ? l10n.downloadingPdf : l10n.downloadPdf),
        style: FilledButton.styleFrom(
          shape: const StadiumBorder(),
        ),
      ),
    );
  }
}
