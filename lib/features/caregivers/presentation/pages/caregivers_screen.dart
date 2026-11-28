import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:medication_reminder/app/injection.dart';
import 'package:medication_reminder/core/network/auth_token_manager.dart';
import 'package:medication_reminder/features/caregivers/presentation/pages/patient_care_dashboard_screen.dart';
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
  bool _acceptingInvite = false;
  List<Map<String, dynamic>> _linkedPatients = [];

  @override
  void initState() {
    super.initState();
    unawaited(_loadLinkedPatients());
  }

  Future<void> _loadLinkedPatients() async {
    try {
      final ds = getIt.isRegistered<RemoteDataSource>()
          ? getIt<RemoteDataSource>()
          : FakeRemoteDataSource();
      final list = await ds.getCaregiverPatients();
      if (mounted) {
        setState(() => _linkedPatients = list);
      }
    } catch (_) {
      // Offline or server not yet reached
    }
  }

  Future<void> _generateInvite() async {
    final l10n = AppLocalizations.of(context)!;
    setState(() => _generatingInvite = true);
    try {
      final ds = getIt.isRegistered<RemoteDataSource>()
          ? getIt<RemoteDataSource>()
          : FakeRemoteDataSource();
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

  Future<void> _showAcceptInviteDialog() async {
    final l10n = AppLocalizations.of(context)!;
    final controller = TextEditingController();
    final code = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.linkPatientOrCaregiver),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.enterInviteCodeHelp),
            const SizedBox(height: 12),
            TextField(
              controller: controller,
              textCapitalization: TextCapitalization.characters,
              decoration: const InputDecoration(
                hintText: 'JR-XXX-XXX',
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, controller.text.trim()),
            child: Text(l10n.linkNow),
          ),
        ],
      ),
    );

    if (code == null || code.isEmpty) return;

    setState(() => _acceptingInvite = true);
    try {
      final ds = getIt.isRegistered<RemoteDataSource>()
          ? getIt<RemoteDataSource>()
          : FakeRemoteDataSource();
      await ds.acceptCaregiverInvite(code);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.accountLinkedSuccess),
            backgroundColor: Theme.of(context).colorScheme.primary,
          ),
        );
        unawaited(_loadLinkedPatients());
      }
    } on Exception catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${l10n.linkFailed}: $error')),
        );
      }
    } finally {
      if (mounted) setState(() => _acceptingInvite = false);
    }
  }

  Future<void> _showServerConfigDialog() async {
    final l10n = AppLocalizations.of(context)!;
    final tokenManager = getIt.isRegistered<AuthTokenManager>()
        ? getIt<AuthTokenManager>()
        : AuthTokenManager();
    final currentUrl = await tokenManager.getServerUrl();
    if (!mounted) return;

    final controller = TextEditingController(text: currentUrl);
    final newUrl = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.serverSettings),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.serverUrl),
            const SizedBox(height: 8),
            TextField(
              controller: controller,
              decoration: const InputDecoration(
                hintText: 'http://10.0.2.2:5000',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              l10n.serverUrlNote,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.outline,
                  ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, controller.text.trim()),
            child: Text(l10n.save),
          ),
        ],
      ),
    );

    if (newUrl != null && newUrl.isNotEmpty) {
      await tokenManager.setServerUrl(newUrl);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.serverUrlUpdated)),
        );
      }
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
        unawaited(_loadLinkedPatients());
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
        title: Text(
          l10n.caregiverPageTitle,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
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
                                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: colors.primary,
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
                          Wrap(
                            spacing: 12,
                            runSpacing: 10,
                            children: [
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
                              OutlinedButton.icon(
                                onPressed: _acceptingInvite
                                    ? null
                                    : _showAcceptInviteDialog,
                                icon: const Icon(Icons.link_rounded),
                                label: Text(l10n.linkPatientEnterCode),
                              ),
                            ],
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
                if (_linkedPatients.isEmpty) ...[
                  Card(
                    child: ListTile(
                      leading: const CircleAvatar(
                        child: Icon(Icons.people_outline),
                      ),
                      title: Text(l10n.noLinkedCaregivers),
                      subtitle: Text(l10n.caregiverConnectionHelp),
                    ),
                  ),
                  const SizedBox(height: 8),
                  OutlinedButton.icon(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute<void>(
                          builder: (context) => PatientCareDashboardScreen(
                            patientId: 'demo-patient-id',
                            patientName: l10n.previewCaregiverDashboard,
                            isPreview: true,
                          ),
                        ),
                      );
                    },
                    icon: const Icon(Icons.preview_rounded),
                    label: Text(l10n.previewCaregiverDashboard),
                  ),
                ] else
                  ..._linkedPatients.map(
                    (p) => Card(
                      margin: const EdgeInsets.only(bottom: 8),
                      elevation: 1,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                        side: BorderSide(color: colors.outlineVariant),
                      ),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(12),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute<void>(
                              builder: (context) => PatientCareDashboardScreen(
                                patientId: p['patientId']?.toString() ?? '',
                                patientName: p['fullName']?.toString() ?? l10n.connectedPatient,
                              ),
                            ),
                          );
                        },
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                          child: Row(
                            children: [
                              CircleAvatar(
                                backgroundColor: colors.primaryContainer,
                                child: Icon(Icons.person, color: colors.primary),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      p['fullName']?.toString() ?? l10n.connectedPatient,
                                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                            fontWeight: FontWeight.bold,
                                          ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      '${p['email'] ?? ''} • ${p['role'] ?? l10n.caregiverRole}',
                                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                            color: colors.onSurfaceVariant,
                                          ),
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: colors.primaryContainer.withValues(alpha: 0.3),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      l10n.followDoses,
                                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                            color: colors.primary,
                                            fontWeight: FontWeight.bold,
                                          ),
                                    ),
                                    const SizedBox(width: 4),
                                    Icon(Icons.arrow_forward_ios, size: 12, color: colors.primary),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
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
                const SizedBox(height: 16),
                OutlinedButton.icon(
                  onPressed: _showServerConfigDialog,
                  icon: const Icon(Icons.dns_outlined),
                  label: Text(l10n.serverSettings),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
