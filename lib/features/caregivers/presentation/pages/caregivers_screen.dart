import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:medication_reminder/app/design_tokens.dart';
import 'package:medication_reminder/app/injection.dart';
import 'package:medication_reminder/core/network/auth_token_manager.dart';
import 'package:medication_reminder/features/caregivers/presentation/pages/patient_care_dashboard_screen.dart';
import 'package:medication_reminder/features/settings/presentation/cubit/settings_cubit.dart';
import 'package:medication_reminder/features/sync/data/datasources/remote_data_source.dart';
import 'package:medication_reminder/features/sync/domain/usecases/sync_worker.dart';
import 'package:medication_reminder/l10n/app_localizations.dart';
import 'package:share_plus/share_plus.dart';

class CaregiversScreen extends StatefulWidget {
  const CaregiversScreen({super.key});

  @override
  State<CaregiversScreen> createState() => _CaregiversScreenState();
}

class _CaregiversScreenState extends State<CaregiversScreen> {
  String? _inviteCode;
  bool _isAuthenticated = false;
  bool _loading = true;
  bool _syncing = false;
  bool _generatingInvite = false;
  bool _acceptingInvite = false;
  List<Map<String, dynamic>> _linkedPatients = [];

  @override
  void initState() {
    super.initState();
    unawaited(_loadState());
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_loading) {
      unawaited(_loadState());
    }
  }

  Future<void> _loadState() async {
    final tokenManager = getIt.isRegistered<AuthTokenManager>()
        ? getIt<AuthTokenManager>()
        : AuthTokenManager();
    final isAuth = await tokenManager.isAuthenticated();

    var patients = <Map<String, dynamic>>[];
    if (isAuth && getIt.isRegistered<RemoteDataSource>()) {
      try {
        patients = await getIt<RemoteDataSource>().getCaregiverPatients();
      } on Object {
        // Offline or server temporarily unreachable
      }
    }

    if (mounted) {
      setState(() {
        _isAuthenticated = isAuth;
        _linkedPatients = patients;
        _loading = false;
      });
    }
  }

  Future<void> _generateInvite() async {
    final l10n = AppLocalizations.of(context)!;
    if (!_isAuthenticated) {
      final signedIn = await context.push<bool>('/auth') ?? false;
      if (signedIn) await _loadState();
      return;
    }

    setState(() => _generatingInvite = true);
    try {
      final code =
          await getIt<RemoteDataSource>().generateCaregiverInviteCode();
      if (mounted) setState(() => _inviteCode = code);
    } on Exception catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              '${l10n.inviteGenerationFailed}: ${error.toString().replaceFirst('Exception: ', '')}',
            ),
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _generatingInvite = false);
    }
  }

  Future<void> _showAcceptInviteDialog() async {
    final l10n = AppLocalizations.of(context)!;
    if (!_isAuthenticated) {
      final signedIn = await context.push<bool>('/auth') ?? false;
      if (signedIn) await _loadState();
      return;
    }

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
      await getIt<RemoteDataSource>().acceptCaregiverInvite(code);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.accountLinkedSuccess),
            backgroundColor: Theme.of(context).colorScheme.primary,
          ),
        );
        unawaited(_loadState());
      }
    } on Exception catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              '${l10n.linkFailed}: ${error.toString().replaceFirst('Exception: ', '')}',
            ),
          ),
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
      if (getIt.isRegistered<SyncWorker>()) {
        await getIt<SyncWorker>().sync();
      }
      await _loadState();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.cloudSyncComplete)),
        );
      }
    } on Exception catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              '${l10n.cloudSyncFailed}: ${error.toString().replaceFirst('Exception: ', '')}',
            ),
          ),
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

  Future<void> _shareInviteCode() async {
    final l10n = AppLocalizations.of(context)!;
    final code = _inviteCode;
    if (code == null) return;
    await SharePlus.instance.share(
      ShareParams(text: '${l10n.appTitle} — ${l10n.inviteCode}: $code'),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).colorScheme;
    final compactHero = MediaQuery.sizeOf(context).width < 420;

    return BlocBuilder<SettingsCubit, SettingsState>(
      builder: (context, settingsState) {
        final isCaregiverMode =
            settingsState.userRole == AppUserRole.caregiver;

        return Scaffold(
          appBar: AppBar(
            title: Text(
              isCaregiverMode
                  ? l10n.caregiverHomeTitle
                  : l10n.caregiverPageTitle,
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
              if (!isCaregiverMode)
                IconButton(
                  tooltip: l10n.settings,
                  icon: const Icon(Icons.settings_outlined),
                  onPressed: () => context.push('/settings'),
                ),
            ],
          ),
          body: _loading
              ? const Center(child: CircularProgressIndicator())
              : RefreshIndicator(
                  onRefresh: _loadState,
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 680),
                      child: SingleChildScrollView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            if (isCaregiverMode)
                              ..._buildCaregiverView(context, l10n, colors)
                            else
                              ..._buildPatientView(
                                context,
                                l10n,
                                colors,
                                compactHero,
                              ),
                            if (kDebugMode) ...[
                              const SizedBox(height: 24),
                              OutlinedButton.icon(
                                onPressed: _showServerConfigDialog,
                                icon: const Icon(Icons.dns_outlined),
                                label: Text(l10n.serverSettings),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
        );
      },
    );
  }

  List<Widget> _buildCaregiverView(
    BuildContext context,
    AppLocalizations l10n,
    ColorScheme colors,
  ) {
    if (!_isAuthenticated) {
      return [
        Card(
          color: colors.surfaceContainerLow,
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                Icon(
                  Icons.account_circle_outlined,
                  size: 56,
                  color: colors.primary,
                ),
                const SizedBox(height: 16),
                Text(
                  l10n.signInRequiredForCaregiver,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                ),
                const SizedBox(height: 8),
                Text(
                  l10n.caregiverSignInSubtitle,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                ),
                const SizedBox(height: 20),
                FilledButton.icon(
                  onPressed: () async {
                    final signedIn = await context.push<bool>('/auth') ?? false;
                    if (signedIn) await _loadState();
                  },
                  icon: const Icon(Icons.login_rounded),
                  label: Text(l10n.signInToContinue),
                  style: FilledButton.styleFrom(
                    minimumSize: const Size.fromHeight(
                      AppDesignTokens.minTouchTargetSize,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: AppDesignTokens.pillRadius,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ];
    }

    return [
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            l10n.linkedPatientsHeading,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          FilledButton.tonalIcon(
            onPressed: _acceptingInvite ? null : _showAcceptInviteDialog,
            icon: const Icon(Icons.link_rounded),
            label: Text(l10n.linkPatientEnterCode),
          ),
        ],
      ),
      const SizedBox(height: 16),
      if (_linkedPatients.isEmpty)
        Card(
          color: colors.surfaceContainerLow,
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                Icon(
                  Icons.people_outline_rounded,
                  size: 56,
                  color: colors.primary,
                ),
                const SizedBox(height: 14),
                Text(
                  l10n.noLinkedPatientsYet,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                ),
                const SizedBox(height: 8),
                Text(
                  l10n.caregiverEmptyInstructions,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                ),
                const SizedBox(height: 20),
                FilledButton.icon(
                  onPressed: _acceptingInvite ? null : _showAcceptInviteDialog,
                  icon: const Icon(Icons.key_rounded),
                  label: Text(l10n.linkPatientEnterCode),
                  style: FilledButton.styleFrom(
                    minimumSize: const Size.fromHeight(
                      AppDesignTokens.minTouchTargetSize,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: AppDesignTokens.pillRadius,
                    ),
                  ),
                ),
              ],
            ),
          ),
        )
      else
        ..._linkedPatients.map((p) => _buildPatientCard(context, p, l10n, colors)),
    ];
  }

  List<Widget> _buildPatientView(
    BuildContext context,
    AppLocalizations l10n,
    ColorScheme colors,
    bool compactHero,
  ) {
    return [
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
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          _isAuthenticated
                              ? l10n.caregiverInviteDescription
                              : l10n.signInToGenerateInvite,
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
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
              if (!_isAuthenticated)
                FilledButton.icon(
                  onPressed: () async {
                    final signedIn = await context.push<bool>('/auth') ?? false;
                    if (signedIn) await _loadState();
                  },
                  icon: const Icon(Icons.login_rounded),
                  label: Text(l10n.signInToContinue),
                  style: FilledButton.styleFrom(
                    minimumSize: const Size.fromHeight(
                      AppDesignTokens.minTouchTargetSize,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: AppDesignTokens.pillRadius,
                    ),
                  ),
                )
              else if (_inviteCode != null)
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: colors.surfaceContainerHigh,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: colors.outlineVariant),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          '${l10n.inviteCode}: $_inviteCode',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: colors.primary,
                              ),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.copy),
                        tooltip: l10n.codeCopied,
                        onPressed: _copyInviteCode,
                      ),
                      IconButton(
                        icon: const Icon(Icons.share_rounded),
                        onPressed: _shareInviteCode,
                      ),
                    ],
                  ),
                )
              else
                FilledButton.icon(
                  onPressed: _generatingInvite ? null : _generateInvite,
                  icon: _generatingInvite
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.person_add),
                  label: Text(
                    _generatingInvite
                        ? l10n.generatingInviteCode
                        : l10n.generateInviteCode,
                  ),
                  style: FilledButton.styleFrom(
                    minimumSize: const Size.fromHeight(
                      AppDesignTokens.minTouchTargetSize,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: AppDesignTokens.pillRadius,
                    ),
                  ),
                ),
            ],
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
    ];
  }

  Widget _buildPatientCard(
    BuildContext context,
    Map<String, dynamic> p,
    AppLocalizations l10n,
    ColorScheme colors,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(color: colors.outlineVariant),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () {
          unawaited(
            Navigator.push(
              context,
              MaterialPageRoute<void>(
                builder: (context) => PatientCareDashboardScreen(
                  patientId: p['patientId']?.toString() ?? '',
                  patientName:
                      p['fullName']?.toString() ?? l10n.connectedPatient,
                ),
              ),
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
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
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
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
                  horizontal: 12,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: colors.primaryContainer.withValues(alpha: 0.35),
                  borderRadius: AppDesignTokens.pillRadius,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      l10n.followDoses,
                      style: Theme.of(context).textTheme.labelMedium?.copyWith(
                            color: colors.primary,
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const SizedBox(width: 4),
                    Icon(
                      Icons.arrow_forward_ios,
                      size: 12,
                      color: colors.primary,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
