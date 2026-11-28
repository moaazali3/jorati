import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:medication_reminder/features/medication/domain/entities/medication.dart';
import 'package:medication_reminder/features/schedule/domain/entities/dose_event.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

enum ReportTemplate {
  doctorSummary,
  medicationSchedule,
  detailedDoseLog,
}

class PdfReportGenerator {
  static final PdfColor _brandPrimary = PdfColor.fromHex('#005F49');
  static final PdfColor _brandSurface = PdfColor.fromHex('#F8FAF9');
  static final PdfColor _brandBorder = PdfColor.fromHex('#CBD5E1');
  static final PdfColor _textMuted = PdfColor.fromHex('#475569');

  static Future<void> generateAndShareReport({
    required ReportTemplate template,
    required double adherencePercentage,
    required int totalTaken,
    required int totalMissed,
    required int totalSkipped,
    required int periodDays,
    required List<Medication> medications,
    required List<DoseEvent> events,
    required String languageCode,
    String patientName = '',
  }) async {
    final isArabic = languageCode == 'ar';
    final textDirection = isArabic ? pw.TextDirection.rtl : pw.TextDirection.ltr;

    pw.Font? baseFont;
    pw.Font? fallbackFont;
    try {
      final arabicBytes = await rootBundle.load(
        'assets/fonts/NotoSansArabic-VariableFont.ttf',
      );
      final latinBytes = await rootBundle.load(
        'assets/fonts/NotoSans-VariableFont.ttf',
      );
      baseFont = pw.Font.ttf(isArabic ? arabicBytes : latinBytes);
      fallbackFont = pw.Font.ttf(isArabic ? latinBytes : arabicBytes);
    } on Object {
      // Fallback to default PDF font if asset bundle is unavailable in tests.
    }

    final theme = baseFont != null
        ? pw.ThemeData.withFont(
            base: baseFont,
            bold: baseFont,
            fontFallback: fallbackFont != null ? [fallbackFont] : const [],
          )
        : pw.ThemeData.base();

    final dateStr = DateFormat('yyyy-MM-dd').format(DateTime.now());
    final medMap = {for (final m in medications) m.id: m};
    final activeMeds = medications.where((m) => m.isActive).toList();

    final pdf = pw.Document(theme: theme)
      ..addPage(
        pw.MultiPage(
          pageFormat: PdfPageFormat.a4,
          textDirection: textDirection,
          margin: const pw.EdgeInsets.all(28),
          header: (_) => _buildHeader(
            template: template,
            isArabic: isArabic,
            patientName: patientName,
            dateStr: dateStr,
            periodDays: periodDays,
          ),
          footer: (ctx) => pw.Container(
            alignment: isArabic
                ? pw.Alignment.centerLeft
                : pw.Alignment.centerRight,
            margin: const pw.EdgeInsets.only(top: 12),
            child: pw.Text(
              isArabic
                  ? 'تطبيق جرعتي • صفحة ${ctx.pageNumber} من ${ctx.pagesCount}'
                  : "Jor'ati • Page ${ctx.pageNumber} of ${ctx.pagesCount}",
              style: pw.TextStyle(fontSize: 10, color: _textMuted),
            ),
          ),
          build: (_) => switch (template) {
            ReportTemplate.doctorSummary => _buildDoctorSummary(
                isArabic: isArabic,
                adherencePercentage: adherencePercentage,
                totalTaken: totalTaken,
                totalMissed: totalMissed,
                totalSkipped: totalSkipped,
                activeMeds: activeMeds,
              ),
            ReportTemplate.medicationSchedule => _buildMedicationSchedule(
                isArabic: isArabic,
                activeMeds: activeMeds,
              ),
            ReportTemplate.detailedDoseLog => _buildDetailedDoseLog(
                isArabic: isArabic,
                events: events,
                medMap: medMap,
              ),
          },
        ),
      );

    final filePrefix = switch (template) {
      ReportTemplate.doctorSummary => 'jorati_doctor_summary',
      ReportTemplate.medicationSchedule => 'jorati_medication_schedule',
      ReportTemplate.detailedDoseLog => 'jorati_dose_history',
    };

    await Printing.sharePdf(
      bytes: await pdf.save(),
      filename: '${filePrefix}_$dateStr.pdf',
    );
  }

  static pw.Widget _buildHeader({
    required ReportTemplate template,
    required bool isArabic,
    required String patientName,
    required String dateStr,
    required int periodDays,
  }) {
    final title = switch (template) {
      ReportTemplate.doctorSummary =>
        isArabic ? 'تقرير الالتزام بالأدوية للطبيب' : 'Doctor Adherence Report',
      ReportTemplate.medicationSchedule =>
        isArabic ? 'جدول الأدوية الحالي' : 'Current Medication Schedule',
      ReportTemplate.detailedDoseLog =>
        isArabic ? 'سجل الجرعات التفصيلي' : 'Detailed Dose History Log',
    };

    return pw.Container(
      padding: const pw.EdgeInsets.all(14),
      margin: const pw.EdgeInsets.only(bottom: 18),
      decoration: pw.BoxDecoration(
        color: _brandSurface,
        border: pw.Border.all(color: _brandPrimary, width: 1.2),
        borderRadius: pw.BorderRadius.circular(10),
      ),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            children: [
              pw.Text(
                title,
                style: pw.TextStyle(
                  fontSize: 18,
                  fontWeight: pw.FontWeight.bold,
                  color: _brandPrimary,
                ),
              ),
              pw.Text(
                isArabic ? 'جرعتي' : "Jor'ati",
                style: pw.TextStyle(
                  fontSize: 14,
                  fontWeight: pw.FontWeight.bold,
                  color: _brandPrimary,
                ),
              ),
            ],
          ),
          pw.SizedBox(height: 6),
          pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            children: [
              pw.Text(
                patientName.isNotEmpty
                    ? (isArabic
                        ? 'المريض: $patientName'
                        : 'Patient: $patientName')
                    : (isArabic ? 'تقرير شخصي' : 'Personal Report'),
                style: pw.TextStyle(fontSize: 11, color: _textMuted),
              ),
              pw.Text(
                isArabic
                    ? 'التاريخ: $dateStr • آخر $periodDays يوم'
                    : 'Date: $dateStr • Last $periodDays days',
                style: pw.TextStyle(fontSize: 11, color: _textMuted),
              ),
            ],
          ),
        ],
      ),
    );
  }

  static List<pw.Widget> _buildDoctorSummary({
    required bool isArabic,
    required double adherencePercentage,
    required int totalTaken,
    required int totalMissed,
    required int totalSkipped,
    required List<Medication> activeMeds,
  }) {
    return [
      pw.Text(
        isArabic ? 'ملخص الالتزام' : 'Adherence Summary',
        style: pw.TextStyle(
          fontSize: 14,
          fontWeight: pw.FontWeight.bold,
          color: _brandPrimary,
        ),
      ),
      pw.SizedBox(height: 8),
      pw.Row(
        children: [
          _kpiBox(
            isArabic ? 'نسبة الالتزام' : 'Adherence',
            '${adherencePercentage.toStringAsFixed(1)}%',
          ),
          pw.SizedBox(width: 8),
          _kpiBox(isArabic ? 'جرعات مأخوذة' : 'Taken', '$totalTaken'),
          pw.SizedBox(width: 8),
          _kpiBox(isArabic ? 'جرعات فائتة' : 'Missed', '$totalMissed'),
          pw.SizedBox(width: 8),
          _kpiBox(isArabic ? 'متخطاة' : 'Skipped', '$totalSkipped'),
        ],
      ),
      pw.SizedBox(height: 18),
      pw.Text(
        isArabic ? 'الأدوية النشطة' : 'Active Medications',
        style: pw.TextStyle(
          fontSize: 14,
          fontWeight: pw.FontWeight.bold,
          color: _brandPrimary,
        ),
      ),
      pw.SizedBox(height: 8),
      _medicationsTable(isArabic: isArabic, activeMeds: activeMeds),
      pw.SizedBox(height: 20),
      pw.Text(
        isArabic ? 'ملاحظات الطبيب / التوقيع' : 'Doctor Notes / Sign-off',
        style: pw.TextStyle(
          fontSize: 14,
          fontWeight: pw.FontWeight.bold,
          color: _brandPrimary,
        ),
      ),
      pw.SizedBox(height: 8),
      pw.Container(
        height: 96,
        decoration: pw.BoxDecoration(
          border: pw.Border.all(color: _brandBorder),
          borderRadius: pw.BorderRadius.circular(8),
        ),
      ),
    ];
  }

  static List<pw.Widget> _buildMedicationSchedule({
    required bool isArabic,
    required List<Medication> activeMeds,
  }) {
    return [
      pw.Text(
        isArabic
            ? 'قائمة الأدوية الحالية (${activeMeds.length})'
            : 'Active Medications (${activeMeds.length})',
        style: pw.TextStyle(
          fontSize: 14,
          fontWeight: pw.FontWeight.bold,
          color: _brandPrimary,
        ),
      ),
      pw.SizedBox(height: 10),
      _medicationsTable(
        isArabic: isArabic,
        activeMeds: activeMeds,
        includeInstructions: true,
      ),
    ];
  }

  static List<pw.Widget> _buildDetailedDoseLog({
    required bool isArabic,
    required List<DoseEvent> events,
    required Map<String, Medication> medMap,
  }) {
    if (events.isEmpty) {
      return [
        pw.Text(
          isArabic
              ? 'لا توجد جرعات مسجّلة خلال هذه الفترة.'
              : 'No recorded doses in this period.',
          style: pw.TextStyle(fontSize: 12, color: _textMuted),
        ),
      ];
    }

    final sorted = [...events]
      ..sort((a, b) => b.scheduledAt.compareTo(a.scheduledAt));
    final dateFmt = DateFormat('yyyy-MM-dd');

    final headers = isArabic
        ? ['التاريخ', 'الوقت', 'الدواء', 'الحالة']
        : ['Date', 'Time', 'Medication', 'Status'];

    final rows = sorted.take(120).map((e) {
      final medName = medMap[e.medicationId]?.name ?? '-';
      return [
        dateFmt.format(e.scheduledAt),
        e.localWallClock,
        medName,
        _statusLabel(e.status, isArabic),
      ];
    }).toList();

    return [
      pw.TableHelper.fromTextArray(
        headers: headers,
        data: rows,
        headerStyle: pw.TextStyle(
          fontSize: 11,
          fontWeight: pw.FontWeight.bold,
          color: PdfColors.white,
        ),
        headerDecoration: pw.BoxDecoration(color: _brandPrimary),
        cellStyle: const pw.TextStyle(fontSize: 10),
        cellPadding: const pw.EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        border: pw.TableBorder.all(color: _brandBorder, width: 0.6),
      ),
    ];
  }

  static pw.Widget _medicationsTable({
    required bool isArabic,
    required List<Medication> activeMeds,
    bool includeInstructions = false,
  }) {
    if (activeMeds.isEmpty) {
      return pw.Text(
        isArabic ? 'لا توجد أدوية مضافة حاليًا.' : 'No active medications.',
        style: pw.TextStyle(fontSize: 12, color: _textMuted),
      );
    }

    final headers = includeInstructions
        ? (isArabic
            ? ['الدواء', 'التركيز / الجرعة', 'الشكل', 'التعليمات', 'الأهمية']
            : ['Medication', 'Strength / Dose', 'Form', 'Instructions', 'Priority'])
        : (isArabic
            ? ['الدواء', 'التركيز / الجرعة', 'الشكل', 'الأهمية']
            : ['Medication', 'Strength / Dose', 'Form', 'Priority']);

    final rows = activeMeds.map((m) {
      final doseText = '${m.strength} (${m.doseAmount} ${m.doseUnit})';
      final priorityText = m.isCritical
          ? (isArabic ? 'حرج' : 'Critical')
          : (isArabic ? 'عادي' : 'Standard');
      if (includeInstructions) {
        return [
          m.name,
          doseText,
          m.form,
          m.instructions?.trim().isNotEmpty == true ? m.instructions! : '-',
          priorityText,
        ];
      }
      return [m.name, doseText, m.form, priorityText];
    }).toList();

    return pw.TableHelper.fromTextArray(
      headers: headers,
      data: rows,
      headerStyle: pw.TextStyle(
        fontSize: 11,
        fontWeight: pw.FontWeight.bold,
        color: PdfColors.white,
      ),
      headerDecoration: pw.BoxDecoration(color: _brandPrimary),
      cellStyle: const pw.TextStyle(fontSize: 10),
      cellPadding: const pw.EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      border: pw.TableBorder.all(color: _brandBorder, width: 0.6),
    );
  }

  static pw.Widget _kpiBox(String label, String value) {
    return pw.Expanded(
      child: pw.Container(
        padding: const pw.EdgeInsets.all(10),
        decoration: pw.BoxDecoration(
          color: _brandSurface,
          border: pw.Border.all(color: _brandBorder),
          borderRadius: pw.BorderRadius.circular(8),
        ),
        child: pw.Column(
          children: [
            pw.Text(
              value,
              style: pw.TextStyle(
                fontSize: 16,
                fontWeight: pw.FontWeight.bold,
                color: _brandPrimary,
              ),
            ),
            pw.SizedBox(height: 3),
            pw.Text(
              label,
              style: pw.TextStyle(fontSize: 9, color: _textMuted),
            ),
          ],
        ),
      ),
    );
  }

  static String _statusLabel(EventStatus status, bool isArabic) {
    return switch (status) {
      EventStatus.taken => isArabic ? 'تم التناول' : 'Taken',
      EventStatus.missed => isArabic ? 'فائتة' : 'Missed',
      EventStatus.skipped => isArabic ? 'متخطاة' : 'Skipped',
      EventStatus.snoozed => isArabic ? 'مؤجلة' : 'Snoozed',
      EventStatus.pending => isArabic ? 'قادمة' : 'Pending',
    };
  }
}
