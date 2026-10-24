import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

class PdfReportGenerator {
  static Future<void> generateAndShareReport({
    required double adherencePercentage,
    required int totalTaken,
    required int totalMissed,
  }) async {
    final pdf = pw.Document()
      ..addPage(
        pw.Page(
          pageFormat: PdfPageFormat.a4,
          build: (context) {
            return pw.Padding(
              padding: const pw.EdgeInsets.all(24),
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Header(
                    level: 0,
                    child: pw.Text(
                      'Medication Adherence Report',
                      style: pw.TextStyle(
                        fontSize: 24,
                        fontWeight: pw.FontWeight.bold,
                      ),
                    ),
                  ),
                  pw.SizedBox(height: 12),
                  pw.Text('Generated on: ${DateTime.now().toIso8601String().split('T').first}'),
                  pw.Divider(),
                  pw.SizedBox(height: 16),
                  pw.Text(
                    'Summary Statistics',
                    style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold),
                  ),
                  pw.SizedBox(height: 8),
                  pw.Bullet(text: 'Adherence Rate: ${adherencePercentage.toStringAsFixed(1)}%'),
                  pw.Bullet(text: 'Total Doses Taken: $totalTaken'),
                  pw.Bullet(text: 'Total Doses Missed: $totalMissed'),
                  pw.SizedBox(height: 24),
                  pw.Text(
                    'Doctor Notes / Sign-off',
                    style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold),
                  ),
                  pw.SizedBox(height: 12),
                  pw.Container(
                    height: 100,
                    decoration: pw.BoxDecoration(
                      border: pw.Border.all(color: PdfColors.grey),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      );

    await Printing.sharePdf(
      bytes: await pdf.save(),
      filename: 'medication_adherence_report.pdf',
    );
  }
}
