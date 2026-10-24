import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:medication_reminder/app/injection.dart';
import 'package:medication_reminder/features/sync/data/datasources/remote_data_source.dart';
import 'package:medication_reminder/features/sync/domain/usecases/sync_worker.dart';
import 'package:medication_reminder/l10n/app_localizations.dart';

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
    final l10n = AppLocalizations.of(context)!;
    setState(() => _generatingInvite = true);
    try {
      final ds = getIt<RemoteDataSource>();
      final code = await ds.generateCaregiverInviteCode();
      if (mounted) setState(() => _inviteCode = code);
    } on Exception catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${l10n.inviteGenerationFailed}: $error')),
        );
      }
    } finally {
      if (mounted) setState(() => _generatingInvite = false);
    }
  }

  Future<void> _triggerSync() async {
    final l10n = AppLocalizations.of(context)!;
    setState(() => _syncing = true);
    try {
      final worker = getIt<SyncWorker>();
      await worker.sync();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.cloudSyncComplete)),
        );
      }
    } on Exception catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${l10n.cloudSyncFailed}: $error')),
        );
      }
    } finally {
      if (mounted) setState(() => _syncing = false);
    }
  }

  Future<void> _copyInviteCode() async {
    final l10n = AppLocalizations.of(context)!;
    final code = _inviteCode;
    if (code == null) return;
    await Clipboard.setData(ClipboardData(text: code));
    if (mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.codeCopied)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).colorScheme;
    final compactHero = MediaQuery.sizeOf(context).width < 420;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.caregiverPageTitle),
        actions: [
          IconButton(
            tooltip: l10n.settings,
            onPressed: () => context.push('/settings'),
            icon: const Icon(Icons.settings_outlined),
          ),
          IconButton(
            icon: _syncing
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.sync),
            onPressed: _syncing ? null : _triggerSync,
            tooltip: l10n.syncNow,
          ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 680),
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Card(
                  color: colors.surfaceContainerLow,
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    l10n.inviteCaregiver,
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleLarge
                                        ?.copyWith(
                                          fontWeight: FontWeight.w700,
                                        ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    l10n.caregiverInviteDescription,
                                    style: Theme.of(context).textTheme.bodyLarge
                                        ?.copyWith(
                                          color: colors.onSurfaceVariant,
                                        ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(width: compactHero ? 12 : 20),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(18),
                              child: Image.asset(
                                'assets/images/medication_routine.jpg',
                                width: compactHero ? 88 : 132,
                                height: compactHero ? 122 : 148,
                                fit: BoxFit.cover,
                                semanticLabel: l10n.caregiverImageDescription,
                              ),
                            ),
                          ],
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
                                color: Theme.of(
                                  context,
                                ).colorScheme.outlineVariant,
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  '${l10n.inviteCode}: $_inviteCode',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.primary,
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
                          FilledButton.icon(
                            onPressed: _generatingInvite
                                ? null
                                : _generateInvite,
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
                                  ? l10n.generatingInviteCode
                                  : l10n.generateInviteCode,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  l10n.caregivers,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                Card(
                  child: ListTile(
                    leading: const CircleAvatar(
                      child: Icon(Icons.people_outline),
                    ),
                    title: Text(l10n.noLinkedCaregivers),
                    subtitle: Text(l10n.caregiverConnectionHelp),
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  l10n.recentCaregiverAlerts,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                Card(
                  child: ListTile(
                    leading: const Icon(Icons.notifications_none),
                    title: Text(l10n.noCaregiverAlerts),
                    subtitle: Text(l10n.caregiverAlertsHelp),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
