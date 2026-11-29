import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:medication_reminder/app/injection.dart';
import 'package:medication_reminder/core/network/auth_token_manager.dart';
import 'package:medication_reminder/core/notifications/alarm_audio.dart';
import 'package:medication_reminder/features/reliability/presentation/pages/reliability_checklist_screen.dart';
import 'package:medication_reminder/features/schedule/domain/usecases/reminder_planner.dart';
import 'package:medication_reminder/features/settings/presentation/cubit/settings_cubit.dart';
import 'package:medication_reminder/features/sync/data/datasources/remote_data_source.dart';
import 'package:medication_reminder/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return BlocProvider.value(
      value: getIt<SettingsCubit>(),
      child: BlocBuilder<SettingsCubit, SettingsState>(
        builder: (context, state) {
          final cubit = getIt<SettingsCubit>();
          final isArabic = state.locale.languageCode == 'ar';
          final colors = Theme.of(context).colorScheme;
          final isEffectiveDark = state.themeMode == ThemeMode.dark ||
              (state.themeMode == ThemeMode.system &&
                  Theme.of(context).brightness == Brightness.dark);

          return Scaffold(
            appBar: AppBar(
              title: Text(l10n.settings),
            ),
            body: ListView(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                  child: Text(
                    l10n.appPreferences,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: colors.primary,
                    ),
                  ),
                ),
                ListTile(
                  leading: const Icon(Icons.person_outline_rounded),
                  title: Text(l10n.userName),
                  subtitle: Text(
                    state.userName.isNotEmpty ? state.userName : l10n.notSet,
                  ),
                  trailing: const Icon(Icons.edit_outlined),
                  onTap: () async {
                    final controller =
                        TextEditingController(text: state.userName);
                    final newName = await showDialog<String>(
                      context: context,
                      builder: (dialogCtx) => AlertDialog(
                        title: Text(l10n.userName),
                        content: TextField(
                          controller: controller,
                          autofocus: true,
                          decoration: InputDecoration(
                            hintText: l10n.enterYourNameHint,
                          ),
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(dialogCtx),
                            child: Text(l10n.cancel),
                          ),
                          FilledButton(
                            onPressed: () => Navigator.pop(
                              dialogCtx,
                              controller.text.trim(),
                            ),
                            child: Text(l10n.saveName),
                          ),
                        ],
                      ),
                    );
                    if (newName != null) {
                      unawaited(cubit.setUserName(newName));
                    }
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.language),
                  title: Text(l10n.language),
                  subtitle: Text(isArabic ? 'العربية' : 'English'),
                  trailing: const Icon(Icons.swap_horiz),
                  onTap: () {
                    final newLang = isArabic ? 'en' : 'ar';
                    unawaited(cubit.setLanguage(newLang));
                  },
                ),
                if (isArabic)
                  SwitchListTile(
                    secondary: const Icon(Icons.numbers),
                    title: Text(l10n.useArabicDigits),
                    value: state.useArabicDigits,
                    onChanged: (val) {
                      unawaited(cubit.setUseArabicDigits(enabled: val));
                    },
                  ),
                ListTile(
                  leading: Icon(
                    state.userRole == AppUserRole.caregiver
                        ? Icons.people_alt_outlined
                        : Icons.person_outline_rounded,
                  ),
                  title: Text(l10n.accountRole),
                  subtitle: Text(
                    state.userRole == AppUserRole.caregiver
                        ? l10n.roleCaregiverTitle
                        : l10n.rolePatientTitle,
                  ),
                  trailing: const Icon(Icons.swap_horiz),
                  onTap: () async {
                    final selectedRole = await showDialog<AppUserRole>(
                      context: context,
                      builder: (dialogCtx) => SimpleDialog(
                        title: Text(l10n.switchAccountRole),
                        children: [
                          SimpleDialogOption(
                            onPressed: () =>
                                Navigator.pop(dialogCtx, AppUserRole.patient),
                            child: ListTile(
                              contentPadding: EdgeInsets.zero,
                              leading: const Icon(Icons.medication_rounded),
                              title: Text(l10n.rolePatientTitle),
                              subtitle: Text(l10n.rolePatientDescription),
                              trailing: state.userRole == AppUserRole.patient
                                  ? Icon(
                                      Icons.check_circle,
                                      color: colors.primary,
                                    )
                                  : null,
                            ),
                          ),
                          SimpleDialogOption(
                            onPressed: () =>
                                Navigator.pop(dialogCtx, AppUserRole.caregiver),
                            child: ListTile(
                              contentPadding: EdgeInsets.zero,
                              leading: const Icon(Icons.people_alt_rounded),
                              title: Text(l10n.roleCaregiverTitle),
                              subtitle: Text(l10n.roleCaregiverDescription),
                              trailing: state.userRole == AppUserRole.caregiver
                                  ? Icon(
                                      Icons.check_circle,
                                      color: colors.primary,
                                    )
                                  : null,
                            ),
                          ),
                        ],
                      ),
                    );
                    if (selectedRole != null &&
                        selectedRole != state.userRole) {
                      await cubit.setUserRole(selectedRole);
                      if (context.mounted) {
                        context.go(
                          selectedRole == AppUserRole.caregiver
                              ? '/caregivers'
                              : '/home',
                        );
                      }
                    }
                  },
                ),
                SwitchListTile(
                  secondary: const Icon(Icons.dark_mode),
                  title: Text(l10n.darkMode),
                  value: isEffectiveDark,
                  onChanged: (val) {
                    unawaited(
                      cubit.setThemeMode(
                        val ? ThemeMode.dark : ThemeMode.light,
                      ),
                    );
                  },
                ),
                const Divider(),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                  child: Text(
                    l10n.alarmsAndReliability,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: colors.primary,
                    ),
                  ),
                ),
                const _AlarmSoundTile(),
                ListTile(
                  leading: const Icon(Icons.verified_user_outlined),
                  title: Text(l10n.reliabilityChecklist),
                  subtitle: Text(l10n.reliabilityChecklistSub),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    unawaited(
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => const ReliabilityChecklistScreen(),
                        ),
                      ),
                    );
                  },
                ),
                SwitchListTile(
                  secondary: const Icon(Icons.lock_outline),
                  title: Text(l10n.lockScreenPrivacy),
                  subtitle: Text(l10n.lockScreenPrivacySub),
                  value: state.hideMedNameOnLockScreen,
                  onChanged: (val) {
                    unawaited(cubit.setHideMedNameOnLockScreen(enabled: val));
                  },
                ),
                const Divider(),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                  child: Text(
                    l10n.reportsAndExport,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: colors.primary,
                    ),
                  ),
                ),
                ListTile(
                  leading: const Icon(Icons.assessment_outlined),
                  title: Text(l10n.adherenceReports),
                  subtitle: Text(l10n.adherenceReportsSub),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => context.push('/adherence'),
                ),
                const _AccountTile(),
                ListTile(
                  leading: const Icon(Icons.cloud_sync_outlined),
                  title: Text(l10n.cloudSync),
                  subtitle: Text(l10n.cloudSyncSub),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => context.push('/sync'),
                ),
                const Divider(),
                ListTile(
                  leading: const Icon(Icons.info_outline),
                  title: Text(l10n.medicalDisclaimer),
                  onTap: () {
                    showAboutDialog(
                      context: context,
                      applicationName: l10n.appTitle,
                      applicationVersion: '1.0.0',
                      children: [
                        const SizedBox(height: 12),
                        Text(l10n.disclaimerText),
                      ],
                    );
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _AccountTile extends StatefulWidget {
  const _AccountTile();

  @override
  State<_AccountTile> createState() => _AccountTileState();
}

class _AccountTileState extends State<_AccountTile> {
  Map<String, String?> _userInfo = {};
  bool _isAuth = false;

  @override
  void initState() {
    super.initState();
    unawaited(_loadUser());
  }

  Future<void> _loadUser() async {
    final tokenManager = getIt.isRegistered<AuthTokenManager>()
        ? getIt<AuthTokenManager>()
        : AuthTokenManager();
    final isAuth = await tokenManager.isAuthenticated();
    final info = await tokenManager.getUser();
    if (mounted) {
      setState(() {
        _isAuth = isAuth;
        _userInfo = info;
      });
    }
  }

  Future<void> _showAuthDialog() async {
    final tokenManager = getIt.isRegistered<AuthTokenManager>()
        ? getIt<AuthTokenManager>()
        : AuthTokenManager();
    if (_isAuth) {
      final logout = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('الحساب المسجل'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('الاسم: ${_userInfo['name'] ?? 'مستخدم'}'),
              const SizedBox(height: 6),
              Text('البريد: ${_userInfo['email'] ?? ''}'),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('إلغاء'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(ctx, true),
              style: FilledButton.styleFrom(backgroundColor: Colors.red),
              child: const Text('تسجيل الخروج'),
            ),
          ],
        ),
      );
      if (logout ?? false) {
        await tokenManager.clearAuth();
        await _loadUser();
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('تم تسجيل الخروج بنجاح')),
          );
        }
      }
      return;
    }

    final emailCtrl = TextEditingController();
    final passCtrl = TextEditingController();
    final nameCtrl = TextEditingController();
    var isRegister = false;

    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (dialogCtx, setDialogState) => AlertDialog(
          title: Text(isRegister ? 'إنشاء حساب سحابي' : 'تسجيل الدخول'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (isRegister) ...[
                  TextField(
                    controller: nameCtrl,
                    decoration: const InputDecoration(
                      labelText: 'الاسم الكامل',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
                TextField(
                  controller: emailCtrl,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    labelText: 'البريد الإلكتروني',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: passCtrl,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: 'كلمة المرور',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextButton(
                  onPressed: () {
                    setDialogState(() => isRegister = !isRegister);
                  },
                  child: Text(
                    isRegister
                        ? 'لديك حساب بالفعل؟ تسجيل الدخول'
                        : 'ليس لديك حساب؟ إنشاء حساب جديد',
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogCtx),
              child: const Text('إلغاء'),
            ),
            FilledButton(
              onPressed: () async {
                final email = emailCtrl.text.trim();
                final pass = passCtrl.text;
                final name = nameCtrl.text.trim();
                if (email.isEmpty || pass.isEmpty) return;

                try {
                  final ds = getIt<RemoteDataSource>();
                  if (isRegister) {
                    await ds.register(
                      email: email,
                      password: pass,
                      fullName: name.isNotEmpty ? name : 'مستخدم جرعتي',
                    );
                  } else {
                    await ds.login(email, pass);
                  }
                  if (ctx.mounted) Navigator.pop(dialogCtx);
                  await _loadUser();
                  if (mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: const Text('تم تسجيل الدخول بنجاح!'),
                        backgroundColor: Theme.of(context).colorScheme.primary,
                      ),
                    );
                  }
                } on Exception catch (e) {
                  if (dialogCtx.mounted) {
                    ScaffoldMessenger.of(dialogCtx).showSnackBar(
                      SnackBar(content: Text('خطأ: $e')),
                    );
                  }
                }
              },
              child: Text(isRegister ? 'إنشاء حساب' : 'دخول'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return ListTile(
      leading: Icon(
        _isAuth ? Icons.verified_user : Icons.account_circle_outlined,
        color: _isAuth ? colors.primary : null,
      ),
      title: Text(_isAuth ? 'الحساب السحابي الموثق' : 'الحساب والمزامنة'),
      subtitle: Text(
        _isAuth
            ? (_userInfo['email'] ?? 'مسجل')
            : 'حساب محلي • اضغط لتسجيل الدخول أو إنشاء حساب',
      ),
      trailing: const Icon(Icons.chevron_right),
      onTap: _showAuthDialog,
    );
  }
}

class _AlarmSoundTile extends StatefulWidget {
  const _AlarmSoundTile();

  @override
  State<_AlarmSoundTile> createState() => _AlarmSoundTileState();
}

class _AlarmSoundTileState extends State<_AlarmSoundTile> {
  String? _soundTitle;

  @override
  void initState() {
    super.initState();
    _loadSoundTitle();
  }

  Future<void> _loadSoundTitle() async {
    final preferences = await SharedPreferences.getInstance();
    if (mounted) {
      setState(() => _soundTitle = preferences.getString('alarm_sound_title'));
    }
  }

  Future<void> _chooseSound() async {
    final l10n = AppLocalizations.of(context)!;
    final preferences = await SharedPreferences.getInstance();
    final result = await AlarmAudio.pickAlarmSound(
      currentUri: preferences.getString('alarm_sound_uri'),
    );
    if (result == null || !mounted) return;
    await preferences.setString('alarm_sound_uri', result['uri']!);
    await preferences.setString('alarm_sound_title', result['title']!);
    setState(() => _soundTitle = result['title']);
    try {
      await getIt<ReminderPlanner>().plan(DateTime.now());
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.alarmSoundUpdated)),
        );
      }
    } on Exception catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${l10n.reminderScheduleUpdateFailed}: $error'),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return ListTile(
      leading: const Icon(Icons.music_note_outlined),
      title: Text(l10n.alarmSound),
      subtitle: Text(_soundTitle ?? l10n.alarmSoundDefault),
      trailing: const Icon(Icons.chevron_right),
      onTap: _chooseSound,
    );
  }
}
