import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:medication_reminder/app/injection.dart';
import 'package:medication_reminder/features/sync/data/datasources/remote_data_source.dart';
import 'package:medication_reminder/features/sync/domain/usecases/sync_worker.dart';

class CaregiversScreen extends StatefulWidget {
  const CaregiversScreen({super.key});

  @override
  State<CaregiversScreen> createState() => _CaregiversScreenState();
}

class _CaregiversScreenState extends State<CaregiversScreen> {
  String? _inviteCode;
  bool _syncing = false;
  bool _generatingInvite = false;

  Future<void> _generateInvite() async {
    setState(() => _generatingInvite = true);
    try {
      final ds = getIt<RemoteDataSource>();
      final code = await ds.generateCaregiverInviteCode();
      if (mounted) setState(() => _inviteCode = code);
    } on Exception catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not generate invite: $error')),
        );
      }
    } finally {
      if (mounted) setState(() => _generatingInvite = false);
    }
  }

  Future<void> _triggerSync() async {
    setState(() => _syncing = true);
    try {
      final worker = getIt<SyncWorker>();
      await worker.sync();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Cloud sync completed successfully!')),
        );
      }
    } on Exception catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Cloud sync failed: $error')),
        );
      }
    } finally {
      if (mounted) setState(() => _syncing = false);
    }
  }

  Future<void> _copyInviteCode() async {
    final code = _inviteCode;
    if (code == null) return;
    await Clipboard.setData(ClipboardData(text: code));
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Code copied to clipboard')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Caregivers & Cloud Sync'),
        actions: [
          IconButton(
            icon: _syncing
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.sync),
            onPressed: _syncing ? null : _triggerSync,
            tooltip: 'Sync Now',
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              color: Theme.of(context).colorScheme.primaryContainer,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Invite a Caregiver',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Caregivers can monitor missed doses and receive alerts if you forget to take your medication.',
                    ),
                    const SizedBox(height: 16),
                    if (_inviteCode != null) ...[
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Theme.of(
                            context,
                          ).colorScheme.surfaceContainerHigh,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: Theme.of(context).colorScheme.outlineVariant,
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Invite Code: $_inviteCode',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Theme.of(context).colorScheme.primary,
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.copy),
                              onPressed: _copyInviteCode,
                            ),
                          ],
                        ),
                      ),
                    ] else ...[
                      ElevatedButton.icon(
                        onPressed: _generatingInvite ? null : _generateInvite,
                        icon: _generatingInvite
                            ? const SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : const Icon(Icons.person_add),
                        label: Text(
                          _generatingInvite
                              ? 'GENERATING...'
                              : 'GENERATE INVITE CODE',
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Linked Family & Patients',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            const Card(
              child: ListTile(
                leading: CircleAvatar(child: Icon(Icons.people_outline)),
                title: Text('No linked family members'),
                subtitle: Text(
                  'Linked patients will appear here when caregiver services are configured.',
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Recent Caregiver Alerts',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            const Card(
              child: ListTile(
                leading: Icon(Icons.notifications_none),
                title: Text('No recent caregiver alerts'),
                subtitle: Text(
                  'Alerts will appear here when caregiver services are configured.',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
