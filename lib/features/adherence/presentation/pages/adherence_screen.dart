import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:medication_reminder/features/adherence/domain/usecases/pdf_report_generator.dart';
import 'package:medication_reminder/features/settings/domain/usecases/backup_restore.dart';

class AdherenceScreen extends StatelessWidget {
  const AdherenceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    const adherenceRate = 92.5;
    const totalTaken = 37;
    const totalMissed = 3;
    const streakDays = 7;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Adherence & Reports'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              color: Theme.of(context).colorScheme.primaryContainer,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  children: [
                    Icon(
                      Icons.local_fire_department,
                      size: 48,
                      color: colors.secondary,
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '$streakDays Days Streak!',
                            style: Theme.of(context).textTheme.headlineSmall
                                ?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.onPrimaryContainer,
                                ),
                          ),
                          const Text(
                            'Great job taking your medications consistently.',
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _buildStatCard(
                    context,
                    title: 'Adherence',
                    value: '$adherenceRate%',
                    color: colors.primary,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildStatCard(
                    context,
                    title: 'Doses Taken',
                    value: '$totalTaken',
                    color: colors.secondary,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildStatCard(
                    context,
                    title: 'Missed',
                    value: '$totalMissed',
                    color: colors.error,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Text(
              'Weekly Overview',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 200,
              child: BarChart(
                BarChartData(
                  borderData: FlBorderData(show: false),
                  titlesData: const FlTitlesData(
                    rightTitles: AxisTitles(),
                    topTitles: AxisTitles(),
                  ),
                  barGroups: <BarChartGroupData>[
                    _makeGroupData(0, 3, colors.primary),
                    _makeGroupData(1, 2, colors.primary),
                    _makeGroupData(2, 4, colors.secondary),
                    _makeGroupData(3, 3, colors.primary),
                    _makeGroupData(4, 2, colors.primary),
                    _makeGroupData(5, 3, colors.primary),
                    _makeGroupData(6, 4, colors.secondary),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 32),
            ElevatedButton.icon(
              onPressed: () async {
                await PdfReportGenerator.generateAndShareReport(
                  adherencePercentage: adherenceRate,
                  totalTaken: totalTaken,
                  totalMissed: totalMissed,
                );
              },
              icon: const Icon(Icons.picture_as_pdf),
              label: const Text('EXPORT PDF REPORT FOR DOCTOR'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                backgroundColor: Theme.of(context).colorScheme.primary,
                foregroundColor: Theme.of(context).colorScheme.onPrimary,
              ),
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: () async {
                await BackupRestoreService.exportBackupJson({
                  'exportedAt': DateTime.now().toIso8601String(),
                  'version': 1,
                  'data': {
                    'medications': <dynamic>[],
                    'doseEvents': <dynamic>[],
                  },
                });
              },
              icon: const Icon(Icons.download),
              label: const Text('EXPORT BACKUP JSON'),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }

  BarChartGroupData _makeGroupData(int x, double y, Color color) {
    return BarChartGroupData(
      x: x,
      barRods: <BarChartRodData>[
        BarChartRodData(
          toY: y,
          color: color,
          width: 16,
          borderRadius: BorderRadius.circular(4),
        ),
      ],
    );
  }

  Widget _buildStatCard(
    BuildContext context, {
    required String title,
    required String value,
    required Color color,
  }) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(
              value,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              title,
              style: TextStyle(
                fontSize: 14,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
