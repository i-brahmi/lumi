import 'dart:io';
import 'dart:math' as math;

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:lume/constants/app_assets.dart';
import 'package:lume/features/home/cubit/device_session_state.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:permission_handler/permission_handler.dart';
import 'package:printing/printing.dart';

class PdfExportResult {
  const PdfExportResult({required this.filename, this.savedPath});

  final String filename;
  final String? savedPath;
}

class SessionPdfService {
  const SessionPdfService();

  static const MethodChannel _downloadsChannel = MethodChannel(
    'lume/downloads',
  );

  static const PdfColor _nightBlue = PdfColor.fromInt(0xFF2C474D);
  static const PdfColor _teal = PdfColor.fromInt(0xFF5999A1);
  static const PdfColor _lightTeal = PdfColor.fromInt(0xFFA2C3C7);
  static const PdfColor _softSurface = PdfColor.fromInt(0xFFE8F0F1);
  static const PdfColor _coral = PdfColor.fromInt(0xFFFB918B);
  static const PdfColor _successBg = PdfColor.fromInt(0xFFDDF4E6);
  static const PdfColor _errorBg = PdfColor.fromInt(0xFFFEE2E2);
  static const PdfColor _warningBg = PdfColor.fromInt(0xFFFEF3C7);
  static const PdfColor _mutedText = PdfColor.fromInt(0xFF5F7A80);
  static const PdfColor _border = PdfColor.fromInt(0xFFDCE7E8);

  Future<Uint8List> buildSessionPdf(
    DeviceSessionState session, {
    DateTime? timestamp,
  }) async {
    final reportTime = timestamp ?? session.lastSessionAt ?? DateTime.now();
    final dateStr = DateFormat('MMMM d, y', 'en_US').format(reportTime);
    final timeStr = DateFormat('h:mm a', 'en_US').format(reportTime);
    final deviceName = session.connectedDevice?.name ?? 'Lumi Pacifier';
    final logoImage = await _loadLogoImage();

    final doc = pw.Document(
      title: 'Lumi Session Report',
      author: 'Lumi',
    );

    doc.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(28),
        footer: (context) => _buildFooter(context, dateStr, timeStr),
        build: (context) => [
          _buildHeader(
            logoImage: logoImage,
            deviceName: deviceName,
            dateStr: dateStr,
            timeStr: timeStr,
            sessionNumber: math.max(1, session.sessionCount),
          ),
          pw.SizedBox(height: 18),
          _buildSectionTitle('Body Signals'),
          pw.SizedBox(height: 8),
          _buildBodySignalsSection(session),
          pw.SizedBox(height: 18),
          _buildSectionTitle('Feeding & Salivary pH'),
          pw.SizedBox(height: 8),
          _buildFeedingSection(session),
          pw.SizedBox(height: 18),
          _buildSectionTitle('Sample Results'),
          pw.SizedBox(height: 8),
          _buildSampleResultsTable(session),
          pw.SizedBox(height: 16),
          _buildAdviceBox(session),
        ],
      ),
    );

    return doc.save();
  }

  Future<PdfExportResult> exportSessionPdf(
    DeviceSessionState session, {
    DateTime? timestamp,
  }) async {
    final reportTime = timestamp ?? session.lastSessionAt ?? DateTime.now();
    final bytes = await buildSessionPdf(session, timestamp: reportTime);
    final stamp = DateFormat('yyyyMMdd_HHmmss', 'en_US').format(reportTime);
    final filename = 'lumi_session_$stamp.pdf';

    String? savedPath;
    Object? saveError;

    if (Platform.isAndroid) {
      try {
        final sdkInt = (await DeviceInfoPlugin().androidInfo).version.sdkInt;
        if (sdkInt < 29) {
          final status = await Permission.storage.request();
          if (!status.isGranted) {
            throw StateError('Storage permission denied');
          }
        }
        savedPath = await _downloadsChannel.invokeMethod<String>(
          'savePdfToDownloads',
          {'bytes': bytes, 'filename': filename},
        );
      } catch (error) {
        saveError = error;
        debugPrint('Native Android Downloads save failed: $error');
      }
    }

    savedPath ??= await _saveCopyIfPossible(bytes, filename);

    var shared = false;
    try {
      shared = await Printing.sharePdf(bytes: bytes, filename: filename);
    } catch (error) {
      debugPrint('Printing.sharePdf failed: $error');
      if (savedPath == null) {
        throw saveError ?? error;
      }
    }

    if (savedPath == null && !shared) {
      throw saveError ?? StateError('Unable to save or share PDF');
    }

    return PdfExportResult(filename: filename, savedPath: savedPath);
  }

  Future<String?> _saveCopyIfPossible(Uint8List bytes, String filename) async {
    try {
      Directory? dir;
      if (Platform.isAndroid) {
        final publicDownloads = Directory('/storage/emulated/0/Download');
        if (await publicDownloads.exists()) {
          try {
            final candidate = File('${publicDownloads.path}/$filename');
            await candidate.writeAsBytes(bytes, flush: true);
            return candidate.path;
          } catch (_) {
            // Fall through to app-scoped directories on Android 11+.
          }
        }
      }

      dir = await getDownloadsDirectory() ??
          await getApplicationDocumentsDirectory();
      final file = File('${dir.path}${Platform.pathSeparator}$filename');
      await file.writeAsBytes(bytes, flush: true);
      return file.path;
    } catch (_) {
      return null;
    }
  }

  Future<pw.MemoryImage?> _loadLogoImage() async {
    try {
      final data = await rootBundle.load(Assets.pacifier);
      return pw.MemoryImage(data.buffer.asUint8List());
    } catch (_) {
      return null;
    }
  }

  pw.Widget _buildHeader({
    required pw.MemoryImage? logoImage,
    required String deviceName,
    required String dateStr,
    required String timeStr,
    required int sessionNumber,
  }) {
    return pw.Container(
      padding: const pw.EdgeInsets.all(18),
      decoration: pw.BoxDecoration(
        color: _softSurface,
        borderRadius: const pw.BorderRadius.all(pw.Radius.circular(14)),
        border: pw.Border.all(color: _border),
      ),
      child: pw.Row(
        crossAxisAlignment: pw.CrossAxisAlignment.center,
        children: [
          if (logoImage != null) ...[
            pw.Container(
              width: 44,
              height: 44,
              padding: const pw.EdgeInsets.all(6),
              decoration: const pw.BoxDecoration(
                color: PdfColors.white,
                borderRadius: pw.BorderRadius.all(pw.Radius.circular(10)),
              ),
              child: pw.Image(logoImage, fit: pw.BoxFit.contain),
            ),
            pw.SizedBox(width: 12),
          ],
          pw.Expanded(
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Text(
                  'LUMI',
                  style: pw.TextStyle(
                    fontSize: 11,
                    fontWeight: pw.FontWeight.bold,
                    color: _teal,
                    letterSpacing: 1.5,
                  ),
                ),
                pw.SizedBox(height: 2),
                pw.Text(
                  'Session Report #$sessionNumber',
                  style: pw.TextStyle(
                    fontSize: 18,
                    fontWeight: pw.FontWeight.bold,
                    color: _nightBlue,
                  ),
                ),
                pw.SizedBox(height: 2),
                pw.Text(
                  'Device: $deviceName',
                  style: const pw.TextStyle(fontSize: 10, color: _mutedText),
                ),
              ],
            ),
          ),
          pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.end,
            children: [
              pw.Text(
                dateStr,
                style: pw.TextStyle(
                  fontSize: 11,
                  fontWeight: pw.FontWeight.bold,
                  color: _nightBlue,
                ),
              ),
              pw.SizedBox(height: 2),
              pw.Text(
                timeStr,
                style: const pw.TextStyle(fontSize: 10, color: _mutedText),
              ),
              pw.SizedBox(height: 4),
              pw.Text(
                '12 min recorded',
                style: const pw.TextStyle(fontSize: 9.5, color: _teal),
              ),
            ],
          ),
        ],
      ),
    );
  }

  pw.Widget _buildSectionTitle(String title) {
    return pw.Text(
      title,
      style: pw.TextStyle(
        fontSize: 13.5,
        fontWeight: pw.FontWeight.bold,
        color: _nightBlue,
      ),
    );
  }

  pw.Widget _buildBodySignalsSection(DeviceSessionState session) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.stretch,
      children: [
        pw.Row(
          children: [
            pw.Expanded(
              child: _metricBox(
                label: 'Heart rate',
                value: '${session.heartRateBpm} bpm',
                valueColor: _coral,
              ),
            ),
            pw.SizedBox(width: 10),
            pw.Expanded(
              child: _metricBox(
                label: 'Temperature',
                value: '${session.temperatureC.toStringAsFixed(1)} °C',
                valueColor: _coral,
              ),
            ),
            pw.SizedBox(width: 10),
            pw.Expanded(
              child: _metricBox(
                label: 'Breathing rhythm',
                value: '${session.breathingRpm} breaths/min',
                valueColor: _coral,
              ),
            ),
          ],
        ),
        pw.SizedBox(height: 10),
        pw.Container(
          padding: const pw.EdgeInsets.all(12),
          decoration: pw.BoxDecoration(
            borderRadius: const pw.BorderRadius.all(pw.Radius.circular(10)),
            border: pw.Border.all(color: _border),
          ),
          child: pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Text(
                'Heart rate trend (${session.heartRateTimes.join(', ')})',
                style: const pw.TextStyle(fontSize: 9.5, color: _mutedText),
              ),
              pw.SizedBox(height: 8),
              pw.SizedBox(
                height: 60,
                width: double.infinity,
                child: pw.CustomPaint(
                  painter: (canvas, size) => _drawHeartRateChart(
                    canvas,
                    size,
                    session.heartRateSeries,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  pw.Widget _buildFeedingSection(DeviceSessionState session) {
    return pw.Row(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Expanded(
          flex: 2,
          child: pw.Container(
            height: 96,
            padding: const pw.EdgeInsets.all(12),
            decoration: pw.BoxDecoration(
              borderRadius: const pw.BorderRadius.all(pw.Radius.circular(10)),
              border: pw.Border.all(color: _border),
            ),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Text(
                  'Sucking pattern (0 s - 30 s)',
                  style: pw.TextStyle(
                    fontSize: 10.5,
                    fontWeight: pw.FontWeight.bold,
                    color: _nightBlue,
                  ),
                ),
                pw.SizedBox(height: 8),
                pw.Expanded(
                  child: pw.SizedBox(
                    width: double.infinity,
                    child: pw.CustomPaint(
                      painter: (canvas, size) => _drawSuckingWaveform(
                        canvas,
                        size,
                        session.sessionCount * 0.6,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        pw.SizedBox(width: 10),
        pw.Expanded(
          child: pw.Container(
            height: 96,
            padding: const pw.EdgeInsets.all(14),
            decoration: const pw.BoxDecoration(
              color: _lightTeal,
              borderRadius: pw.BorderRadius.all(pw.Radius.circular(10)),
            ),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              mainAxisAlignment: pw.MainAxisAlignment.center,
              children: [
                pw.Text(
                  'Salivary pH',
                  style: pw.TextStyle(
                    fontSize: 10.5,
                    fontWeight: pw.FontWeight.bold,
                    color: _nightBlue,
                  ),
                ),
                pw.SizedBox(height: 6),
                pw.Text(
                  session.salivaryPh.toStringAsFixed(1),
                  style: pw.TextStyle(
                    fontSize: 22,
                    fontWeight: pw.FontWeight.bold,
                    color: _nightBlue,
                  ),
                ),
                pw.SizedBox(height: 2),
                pw.Text(
                  'Session reading',
                  style: pw.TextStyle(fontSize: 9, color: _nightBlue),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  pw.Widget _buildSampleResultsTable(DeviceSessionState session) {
    final rows = [
      ('Respiratory viruses', 'RSV', session.rsv),
      ('Respiratory viruses', 'Influenza (flu)', session.influenza),
      ('Respiratory viruses', 'COVID-19 (SARS-CoV-2)', session.covid19),
      ('Bacteria', 'Strep', session.strep),
      ('Complex proteins', 'CRP', session.crp),
      ('Complex proteins', 'Cytokines', session.cytokines),
    ];

    return pw.Table(
      border: pw.TableBorder.all(color: _border, width: 0.7),
      columnWidths: {
        0: const pw.FlexColumnWidth(2),
        1: const pw.FlexColumnWidth(2.4),
        2: const pw.FlexColumnWidth(1.6),
      },
      children: [
        pw.TableRow(
          decoration: const pw.BoxDecoration(color: _softSurface),
          children: [
            _tableHeaderCell('Category'),
            _tableHeaderCell('Marker'),
            _tableHeaderCell('Result'),
          ],
        ),
        for (final row in rows)
          pw.TableRow(
            children: [
              _tableCell(row.$1, color: _mutedText),
              _tableCell(row.$2, bold: true),
              pw.Padding(
                padding: const pw.EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 6,
                ),
                child: _statusBadge(row.$3),
              ),
            ],
          ),
      ],
    );
  }

  pw.Widget _buildAdviceBox(DeviceSessionState session) {
    final summary = switch (session.phase) {
      SessionPhase.ready =>
        'No tested markers were detected in this session sample. This does not rule out illness.',
      SessionPhase.collecting =>
        'Sample collection is currently in progress.',
      SessionPhase.disconnected =>
        'No test was run yet. These readings are illustrative only.',
    };

    return pw.Container(
      padding: const pw.EdgeInsets.all(14),
      decoration: pw.BoxDecoration(
        color: _softSurface,
        borderRadius: const pw.BorderRadius.all(pw.Radius.circular(10)),
        border: pw.Border.all(color: _border),
      ),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Text(
            'Guidance & Notice',
            style: pw.TextStyle(
              fontSize: 11,
              fontWeight: pw.FontWeight.bold,
              color: _nightBlue,
            ),
          ),
          pw.SizedBox(height: 4),
          pw.Text(
            summary,
            style: const pw.TextStyle(fontSize: 9.5, color: _nightBlue),
          ),
          pw.SizedBox(height: 4),
          pw.Text(
            'Not a medical diagnosis. If your baby seems unwell, contact their pediatrician rather than relying on app results.',
            style: pw.TextStyle(fontSize: 9, color: _mutedText),
          ),
        ],
      ),
    );
  }

  pw.Widget _buildFooter(
    pw.Context context,
    String dateStr,
    String timeStr,
  ) {
    return pw.Container(
      padding: const pw.EdgeInsets.only(top: 8),
      decoration: const pw.BoxDecoration(
        border: pw.Border(top: pw.BorderSide(color: _border, width: 0.7)),
      ),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        children: [
          pw.Text(
            'Generated by Lumi on $dateStr at $timeStr',
            style: const pw.TextStyle(fontSize: 8.5, color: _mutedText),
          ),
          pw.Text(
            'Page ${context.pageNumber} of ${context.pagesCount}',
            style: const pw.TextStyle(fontSize: 8.5, color: _mutedText),
          ),
        ],
      ),
    );
  }

  pw.Widget _metricBox({
    required String label,
    required String value,
    required PdfColor valueColor,
  }) {
    return pw.Container(
      padding: const pw.EdgeInsets.all(12),
      decoration: pw.BoxDecoration(
        color: _softSurface,
        borderRadius: const pw.BorderRadius.all(pw.Radius.circular(10)),
      ),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Text(
            label,
            style: const pw.TextStyle(fontSize: 9.5, color: _mutedText),
          ),
          pw.SizedBox(height: 4),
          pw.Text(
            value,
            style: pw.TextStyle(
              fontSize: 14,
              fontWeight: pw.FontWeight.bold,
              color: valueColor,
            ),
          ),
        ],
      ),
    );
  }

  pw.Widget _tableHeaderCell(String text) {
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(horizontal: 8, vertical: 7),
      child: pw.Text(
        text,
        style: pw.TextStyle(
          fontSize: 9.5,
          fontWeight: pw.FontWeight.bold,
          color: _nightBlue,
        ),
      ),
    );
  }

  pw.Widget _tableCell(
    String text, {
    bool bold = false,
    PdfColor color = _nightBlue,
  }) {
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(horizontal: 8, vertical: 7),
      child: pw.Text(
        text,
        style: pw.TextStyle(
          fontSize: 9.5,
          fontWeight: bold ? pw.FontWeight.bold : pw.FontWeight.normal,
          color: color,
        ),
      ),
    );
  }

  pw.Widget _statusBadge(SampleMarkerStatus status) {
    final (label, bg, fg) = switch (status) {
      SampleMarkerStatus.notTested => ('Not tested', _softSurface, _mutedText),
      SampleMarkerStatus.notDetected => ('Not detected', _successBg, _nightBlue),
      SampleMarkerStatus.detected => ('Detected', _errorBg, _coral),
      SampleMarkerStatus.inconclusive => (
        'Inconclusive',
        _warningBg,
        _nightBlue,
      ),
    };

    return pw.Container(
      padding: const pw.EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: pw.BoxDecoration(
        color: bg,
        borderRadius: const pw.BorderRadius.all(pw.Radius.circular(8)),
      ),
      child: pw.Text(
        label,
        style: pw.TextStyle(
          fontSize: 8.5,
          fontWeight: pw.FontWeight.bold,
          color: fg,
        ),
      ),
    );
  }

  void _drawHeartRateChart(
    PdfGraphics canvas,
    PdfPoint size,
    List<double> values,
  ) {
    if (values.length < 2) return;
    final minVal = values.reduce(math.min) - 6;
    final maxVal = values.reduce(math.max) + 6;
    final range = math.max(1.0, maxVal - minVal);

    canvas
      ..setStrokeColor(_border)
      ..setLineWidth(0.8)
      ..drawLine(0, 2, size.x, 2)
      ..strokePath();

    canvas
      ..setStrokeColor(_nightBlue)
      ..setLineWidth(1.5);

    for (var i = 0; i < values.length; i++) {
      final x = (i / (values.length - 1)) * size.x;
      final y = 4 + ((values[i] - minVal) / range) * (size.y - 8);
      if (i == 0) {
        canvas.moveTo(x, y);
      } else {
        canvas.lineTo(x, y);
      }
    }
    canvas.strokePath();
  }

  void _drawSuckingWaveform(
    PdfGraphics canvas,
    PdfPoint size,
    double phaseOffset,
  ) {
    final midY = size.y / 2;
    canvas
      ..setStrokeColor(_border)
      ..setLineWidth(0.7)
      ..drawLine(0, midY, size.x, midY)
      ..strokePath();

    canvas
      ..setStrokeColor(_coral)
      ..setLineWidth(1.4);

    const samples = 110;
    for (var i = 0; i <= samples; i++) {
      final t = i / samples;
      final x = t * size.x;
      final burst =
          (math.sin(t * math.pi * 5.2 - 0.5).clamp(0.0, 1.0)) * 0.78 + 0.14;
      final fade = math.sin(t * math.pi).clamp(0.15, 1.0);
      final osc = math.sin(t * math.pi * 34 + phaseOffset);
      final y = midY + (size.y * 0.36) * burst * fade * osc;
      if (i == 0) {
        canvas.moveTo(x, y);
      } else {
        canvas.lineTo(x, y);
      }
    }
    canvas.strokePath();
  }
}
