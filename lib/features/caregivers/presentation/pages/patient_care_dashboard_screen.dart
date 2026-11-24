import 'dart:async';
import 'package:flutter/material.dart';
import 'package:medication_reminder/app/injection.dart';
import 'package:medication_reminder/features/sync/data/datasources/remote_data_source.dart';
import 'package:share_plus/share_plus.dart';

class PatientCareDashboardScreen extends StatefulWidget {
  const PatientCareDashboardScreen({
    required this.patientId,
    required this.patientName,
    super.key,
  });

  final String patientId;
  final String patientName;

  @override
  State<PatientCareDashboardScreen> createState() =>
      _PatientCareDashboardScreenState();
}

class _PatientCareDashboardScreenState
    extends State<PatientCareDashboardScreen> {
  bool _loading = true;
  String? _errorMessage;
  Map<String, dynamic>? _dashboardData;
  bool _actionInProgress = false;

  @override
  void initState() {
    super.initState();
    unawaited(_loadDashboard());
  }

  Future<void> _loadDashboard() async {
    setState(() {
      _loading = true;
      _errorMessage = null;
    });

    try {
      final ds = getIt.isRegistered<RemoteDataSource>()
          ? getIt<RemoteDataSource>()
          : FakeRemoteDataSource();
      final data = await ds.getPatientDashboard(widget.patientId);
      if (mounted) {
        setState(() {
          _dashboardData = data;
          _loading = false;
        });
      }
    } on Exception catch (e) {
      if (mounted) {
        setState(() {
          _errorMessage = e.toString().replaceFirst('Exception: ', '');
          _loading = false;
        });
      }
    }
  }

  Future<void> _confirmMarkTaken(String doseId, String medicationName) async {
    final noteController = TextEditingController();
    final shouldProceed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('تأكيد إعطاء الجرعة'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('هل تأكدت من أخذ جرعة $medicationName للمريض بنفسك؟'),
            const SizedBox(height: 12),
            TextField(
              controller: noteController,
              decoration: const InputDecoration(
                labelText: 'ملاحظة (اختياري)',
                hintText: 'مثال: أخذها بعد وجبة الإفطار',
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('إلغاء'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('تأكيد الأخذ الآن'),
          ),
        ],
      ),
    );

    if (shouldProceed != true) return;

    setState(() => _actionInProgress = true);
    try {
      final ds = getIt.isRegistered<RemoteDataSource>()
          ? getIt<RemoteDataSource>()
          : FakeRemoteDataSource();
      await ds.markPatientDoseTaken(
        patientId: widget.patientId,
        doseId: doseId,
        note: noteController.text.trim().isEmpty ? null : noteController.text.trim(),
      );
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('تم تسجيل جرعة $medicationName كـ مأخوذة بنجاح!'),
            backgroundColor: const Color(0xFF005F49),
          ),
        );
        await _loadDashboard();
      }
    } on Exception catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('فشل تسجيل الجرعة: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _actionInProgress = false);
    }
  }

  void _shareCheckInMessage(String medicationName, String time) {
    final message =
        'السلام عليكم يا ${widget.patientName}، بطمن عليك يا غالي، هل أخذت جرعة دواء $medicationName المقررة الساعة $time؟ طمني وربنا يحفظك ويعافيك يا رب ❤️';
    unawaited(Share.share(message, subject: 'تذكير واطمئنان على الدواء'));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.patientName,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            const Text(
              'لوحة رعاية ومتابعة المريض',
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'تحديث البيانات',
            onPressed: _loading ? null : _loadDashboard,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: _buildBody(theme, colors),
    );
  }

  Widget _buildBody(ThemeData theme, ColorScheme colors) {
    if (_loading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_errorMessage != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.cloud_off_rounded, size: 48, color: Colors.red),
              const SizedBox(height: 16),
              Text(
                'تعذر تحميل بيانات المريض',
                style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                _errorMessage!,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 20),
              FilledButton.icon(
                onPressed: _loadDashboard,
                icon: const Icon(Icons.refresh),
                label: const Text('إعادة المحاولة'),
              ),
            ],
          ),
        ),
      );
    }

    final data = _dashboardData ?? {};
    final hasCriticalAlert = data['hasCriticalAlert'] as bool? ?? false;
    final totalDoses = data['totalDosesToday'] as int? ?? 0;
    final takenDoses = data['takenDosesCount'] as int? ?? 0;
    final missedDoses = data['missedDosesCount'] as int? ?? 0;
    final pendingDoses = data['pendingDosesCount'] as int? ?? 0;
    final rawDoses = data['doses'] as List<dynamic>? ?? [];
    final doses = rawDoses.cast<Map<String, dynamic>>();

    return RefreshIndicator(
      onRefresh: _loadDashboard,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Peace of Mind Hero Card
          _buildPeaceOfMindCard(hasCriticalAlert, takenDoses, totalDoses),

          const SizedBox(height: 16),

          // Daily Statistics Row
          _buildStatsRow(totalDoses, takenDoses, missedDoses, pendingDoses),

          const SizedBox(height: 24),

          // Header for today's timeline
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'جدول جرعات اليوم',
                style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: colors.primaryContainer.withOpacity(0.5),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  'اليوم (${doses.length} جرعات)',
                  style: TextStyle(
                    color: colors.primary,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          if (doses.isEmpty)
            Card(
              elevation: 0,
              color: Colors.grey.shade50,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: BorderSide(color: Colors.grey.shade200),
              ),
              child: const Padding(
                padding: EdgeInsets.all(24),
                child: Center(
                  child: Text(
                    'لا توجد جرعات مجدولة لهذا المريض اليوم.',
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
              ),
            )
          else
            ...doses.map((dose) => _buildDoseItemCard(dose, theme, colors)),

          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildPeaceOfMindCard(
    bool hasCriticalAlert,
    int takenCount,
    int totalCount,
  ) {
    if (hasCriticalAlert) {
      return Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFFFFEBEE),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFEF5350)),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: const BoxDecoration(
                color: Color(0xFFD32F2F),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.warning_amber_rounded, color: Colors.white, size: 28),
            ),
            const SizedBox(width: 16),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'تنبيه حرج يحتاج متابعتك!',
                    style: TextStyle(
                      color: Color(0xFFB71C1C),
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'هناك جرعة دواء هامة تم إغلاق منبهها أو لم تؤخذ في موعدها. يرجى التواصل مع المريض للاطمئنان.',
                    style: TextStyle(color: Color(0xFFC62828), fontSize: 12),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    }

    final isAllTaken = totalCount > 0 && takenCount == totalCount;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFE8F5E9),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF81C784)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: const BoxDecoration(
              color: Color(0xFF2E7D32),
              shape: BoxShape.circle,
            ),
            child: Icon(
              isAllTaken ? Icons.verified_rounded : Icons.health_and_safety_outlined,
              color: Colors.white,
              size: 28,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isAllTaken ? 'ممتاز! كل جرعات اليوم أُخذت' : 'الوالد في حالة متابعة منتظمة',
                  style: const TextStyle(
                    color: Color(0xFF1B5E20),
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  isAllTaken
                      ? 'تم تناول جميع أدوية اليوم بنجاح وراحة بال تامة.'
                      : 'تم الالتزام بـ $takenCount من $totalCount جرعات حتى الآن.',
                  style: const TextStyle(color: Color(0xFF2E7D32), fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsRow(int total, int taken, int missed, int pending) {
    return Row(
      children: [
        Expanded(child: _buildStatBadge('المجموع', '$total', Colors.blueGrey)),
        const SizedBox(width: 8),
        Expanded(child: _buildStatBadge('أُخذت', '$taken', const Color(0xFF2E7D32))),
        const SizedBox(width: 8),
        Expanded(child: _buildStatBadge('فائتة', '$missed', const Color(0xFFC62828))),
        const SizedBox(width: 8),
        Expanded(child: _buildStatBadge('قادمة', '$pending', const Color(0xFFE65100))),
      ],
    );
  }

  Widget _buildStatBadge(String label, String count, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Column(
        children: [
          Text(
            count,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: TextStyle(fontSize: 11, color: color.withOpacity(0.8)),
          ),
        ],
      ),
    );
  }

  Widget _buildDoseItemCard(
    Map<String, dynamic> dose,
    ThemeData theme,
    ColorScheme colors,
  ) {
    final doseId = dose['doseId']?.toString() ?? '';
    final medName = dose['medicationName']?.toString() ?? 'دواء';
    final strength = dose['strength']?.toString() ?? '';
    final unit = dose['doseUnit']?.toString() ?? 'قرص';
    final amount = dose['doseAmount']?.toString() ?? '1';
    final isCritical = dose['isCritical'] as bool? ?? false;
    final time = dose['localWallClock']?.toString() ?? '';
    final status = dose['status']?.toString() ?? 'Pending';
    final narrative = dose['narrative']?.toString() ?? '';

    Color statusColor;
    IconData statusIcon;

    switch (status) {
      case 'Taken':
        statusColor = const Color(0xFF2E7D32);
        statusIcon = Icons.check_circle_rounded;
        break;
      case 'Snoozed':
        statusColor = const Color(0xFFF57C00);
        statusIcon = Icons.snooze_rounded;
        break;
      case 'Skipped':
      case 'Missed':
        statusColor = const Color(0xFFC62828);
        statusIcon = Icons.cancel_rounded;
        break;
      default:
        statusColor = Colors.blueGrey;
        statusIcon = Icons.schedule_rounded;
        break;
    }

    final isResolved = status == 'Taken';

    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: isCritical && !isResolved
              ? const Color(0xFFEF5350)
              : Colors.grey.shade200,
          width: isCritical && !isResolved ? 1.5 : 1,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: statusColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(statusIcon, color: statusColor, size: 24),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              medName,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ),
                          Text(
                            time,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: colors.primary,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '$amount $unit • $strength',
                        style: const TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            // Narrative bar
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: statusColor.withOpacity(0.06),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  if (isCritical)
                    Container(
                      margin: const EdgeInsets.only(left: 8),
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: const Color(0xFFB71C1C),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: const Text(
                        'دواء حرج',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  Expanded(
                    child: Text(
                      narrative,
                      style: TextStyle(
                        fontSize: 12,
                        color: statusColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Quick Actions Bar (if not taken)
            if (!isResolved) ...[
              const SizedBox(height: 12),
              const Divider(height: 1),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      visualDensity: VisualDensity.compact,
                    ),
                    onPressed: () => _shareCheckInMessage(medName, time),
                    icon: const Icon(Icons.chat_outlined, size: 16),
                    label: const Text('اطمئنان (واتساب/مشاركة)', style: TextStyle(fontSize: 12)),
                  ),
                  const SizedBox(width: 8),
                  FilledButton.icon(
                    style: FilledButton.styleFrom(
                      backgroundColor: const Color(0xFF005F49),
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      visualDensity: VisualDensity.compact,
                    ),
                    onPressed: _actionInProgress
                        ? null
                        : () => _confirmMarkTaken(doseId, medName),
                    icon: const Icon(Icons.check, size: 16),
                    label: const Text('أعطيته الجرعة بنفسي', style: TextStyle(fontSize: 12)),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
