import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medication_reminder/app/design_tokens.dart';
import 'package:medication_reminder/app/injection.dart';
import 'package:medication_reminder/core/notifications/notification_service.dart';
import 'package:medication_reminder/features/schedule/domain/usecases/reminder_planner.dart';
import 'package:medication_reminder/features/settings/presentation/cubit/settings_cubit.dart';
import 'package:medication_reminder/features/sync/data/datasources/remote_data_source.dart';
import 'package:medication_reminder/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _inviteCodeController = TextEditingController();
  int _currentPage = 0;
  bool _showLanguagePicker = true;
  bool _showRolePicker = false;
  bool _showNamePrompt = false;
  bool _showCaregiverAuth = false;
  bool _showCaregiverInvite = false;
  bool _isRegisterMode = true;
  bool _authBusy = false;
  bool _inviteBusy = false;
  bool _isStarting = false;
  AppUserRole _selectedRole = AppUserRole.patient;

  Future<void> _chooseLanguage(String languageCode) async {
    await getIt<SettingsCubit>().setLanguage(languageCode);
    if (mounted) {
      setState(() {
        _showLanguagePicker = false;
        _showRolePicker = true;
      });
    }
  }

  Future<void> _chooseRole(AppUserRole role) async {
    await getIt<SettingsCubit>().setUserRole(role);
    if (mounted) {
      setState(() {
        _selectedRole = role;
        _showRolePicker = false;
        if (role == AppUserRole.caregiver) {
          _showCaregiverAuth = true;
        } else {
          _showNamePrompt = true;
        }
      });
    }
  }

  Future<void> _submitCaregiverAuth() async {
    final email = _emailController.text.trim();
    final password = _passwordController.text;
    final fullName = _nameController.text.trim();
    if (email.isEmpty || password.isEmpty) return;

    setState(() => _authBusy = true);
    try {
      final ds = getIt<RemoteDataSource>();
      if (_isRegisterMode) {
        final effectiveName = fullName.isNotEmpty ? fullName : email.split('@').first;
        await ds.register(
          email: email,
          password: password,
          fullName: effectiveName,
        );
        await getIt<SettingsCubit>().setUserName(effectiveName);
      } else {
        final data = await ds.login(email, password);
        final serverName = data['fullName']?.toString().trim() ?? '';
        if (serverName.isNotEmpty) {
          await getIt<SettingsCubit>().setUserName(serverName);
        }
      }
      if (!mounted) return;
      setState(() {
        _showCaregiverAuth = false;
        _showCaregiverInvite = true;
      });
    } on Exception catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(error.toString().replaceFirst('Exception: ', ''))),
        );
      }
    } finally {
      if (mounted) setState(() => _authBusy = false);
    }
  }

  Future<void> _completeCaregiverOnboarding({bool linkCode = false}) async {
    final l10n = AppLocalizations.of(context)!;
    if (linkCode) {
      final code = _inviteCodeController.text.trim();
      if (code.isEmpty) return;
      setState(() => _inviteBusy = true);
      try {
        await getIt<RemoteDataSource>().acceptCaregiverInvite(code);
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(l10n.accountLinkedSuccess)),
          );
        }
      } on Exception catch (error) {
        if (mounted) {
          setState(() => _inviteBusy = false);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                '${l10n.linkFailed}: ${error.toString().replaceFirst('Exception: ', '')}',
              ),
            ),
          );
        }
        return;
      }
    }

    final preferences = await SharedPreferences.getInstance();
    await preferences.setBool('onboarding_completed', true);
    if (mounted) context.go('/caregivers');
  }

  Future<void> _finishOnboarding() async {
    final l10n = AppLocalizations.of(context)!;
    if (_selectedRole == AppUserRole.caregiver) {
      setState(() => _isStarting = true);
      final preferences = await SharedPreferences.getInstance();
      await preferences.setBool('onboarding_completed', true);
      if (mounted) context.go('/caregivers');
      return;
    }

    final shouldContinue = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        icon: const Icon(Icons.alarm_on_rounded, size: 40),
        title: Text(l10n.alarmSetupTitle),
        content: Text(l10n.alarmSetupExplanation),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(l10n.continueLabel),
          ),
        ],
      ),
    );
    if (shouldContinue != true || !mounted) return;

    setState(() => _isStarting = true);
    try {
      await getIt<NotificationService>().requestPermissions();
      final preferences = await SharedPreferences.getInstance();
      await preferences.setBool('onboarding_completed', true);
      await getIt<ReminderPlanner>().plan(DateTime.now());
      if (mounted) context.go('/home');
    } on Exception {
      if (!mounted) return;
      final preferences = await SharedPreferences.getInstance();
      await preferences.setBool('onboarding_completed', true);
      context.go('/home');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.alarmSetupIncomplete)),
      );
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _inviteCodeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).colorScheme;

    if (_showLanguagePicker) {
      return Scaffold(
        body: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(28),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Icon(
                    Icons.medication_rounded,
                    size: 76,
                    color: colors.primary,
                  ),
                  const SizedBox(height: 28),
                  Text(
                    l10n.chooseLanguage,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    l10n.chooseLanguageDescription,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  const SizedBox(height: 28),
                  FilledButton.icon(
                    onPressed: () => unawaited(_chooseLanguage('ar')),
                    icon: const Icon(Icons.language_rounded),
                    label: const Text('العربية'),
                    style: FilledButton.styleFrom(
                      minimumSize: const Size.fromHeight(64),
                      shape: RoundedRectangleBorder(
                        borderRadius: AppDesignTokens.pillRadius,
                      ),
                      textStyle: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  OutlinedButton.icon(
                    onPressed: () => unawaited(_chooseLanguage('en')),
                    icon: const Icon(Icons.language_rounded),
                    label: const Text('English'),
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size.fromHeight(64),
                      shape: RoundedRectangleBorder(
                        borderRadius: AppDesignTokens.pillRadius,
                      ),
                      textStyle: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    if (_showRolePicker) {
      return Scaffold(
        body: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(28),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Icon(
                    Icons.groups_rounded,
                    size: 72,
                    color: colors.primary,
                  ),
                  const SizedBox(height: 24),
                  Text(
                    l10n.chooseRoleTitle,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    l10n.chooseRoleSubtitle,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                  ),
                  const SizedBox(height: 28),
                  _RoleSelectionCard(
                    icon: Icons.medication_rounded,
                    title: l10n.rolePatientTitle,
                    description: l10n.rolePatientDescription,
                    accentColor: colors.primary,
                    onTap: () => unawaited(_chooseRole(AppUserRole.patient)),
                  ),
                  const SizedBox(height: 18),
                  _RoleSelectionCard(
                    icon: Icons.people_alt_rounded,
                    title: l10n.roleCaregiverTitle,
                    description: l10n.roleCaregiverDescription,
                    accentColor: colors.tertiary,
                    onTap: () => unawaited(_chooseRole(AppUserRole.caregiver)),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    if (_showCaregiverAuth) {
      return Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => setState(() {
              _showCaregiverAuth = false;
              _showRolePicker = true;
            }),
          ),
        ),
        body: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(28),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Icon(
                    Icons.verified_user_outlined,
                    size: 64,
                    color: colors.primary,
                  ),
                  const SizedBox(height: 20),
                  Text(
                    l10n.caregiverSignInTitle,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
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
                  const SizedBox(height: 24),
                  if (_isRegisterMode) ...[
                    TextField(
                      controller: _nameController,
                      textInputAction: TextInputAction.next,
                      decoration: InputDecoration(
                        labelText: l10n.fullNameLabel,
                        prefixIcon: const Icon(Icons.person_outline),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                  ],
                  TextField(
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.next,
                    decoration: InputDecoration(
                      labelText: l10n.emailLabel,
                      prefixIcon: const Icon(Icons.email_outlined),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  TextField(
                    controller: _passwordController,
                    obscureText: true,
                    textInputAction: TextInputAction.done,
                    onSubmitted: (_) => unawaited(_submitCaregiverAuth()),
                    decoration: InputDecoration(
                      labelText: l10n.passwordLabel,
                      prefixIcon: const Icon(Icons.lock_outline),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  FilledButton(
                    onPressed:
                        _authBusy ? null : () => unawaited(_submitCaregiverAuth()),
                    style: FilledButton.styleFrom(
                      minimumSize: const Size.fromHeight(56),
                      shape: RoundedRectangleBorder(
                        borderRadius: AppDesignTokens.pillRadius,
                      ),
                    ),
                    child: _authBusy
                        ? const SizedBox.square(
                            dimension: 22,
                            child: CircularProgressIndicator(strokeWidth: 2.5),
                          )
                        : Text(
                            _isRegisterMode
                                ? l10n.createAccountLabel
                                : l10n.signInLabel,
                          ),
                  ),
                  const SizedBox(height: 12),
                  TextButton(
                    onPressed: _authBusy
                        ? null
                        : () => setState(() => _isRegisterMode = !_isRegisterMode),
                    child: Text(
                      _isRegisterMode
                          ? l10n.haveAccountSignIn
                          : l10n.noAccountCreate,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    if (_showCaregiverInvite) {
      return Scaffold(
        body: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(28),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Icon(
                    Icons.link_rounded,
                    size: 64,
                    color: colors.primary,
                  ),
                  const SizedBox(height: 20),
                  Text(
                    l10n.caregiverInviteStepTitle,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    l10n.caregiverInviteStepSubtitle,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                  ),
                  const SizedBox(height: 24),
                  TextField(
                    controller: _inviteCodeController,
                    textCapitalization: TextCapitalization.characters,
                    textInputAction: TextInputAction.done,
                    decoration: InputDecoration(
                      labelText: l10n.inviteCode,
                      hintText: 'JR-XXX-XXX',
                      prefixIcon: const Icon(Icons.key_rounded),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  FilledButton(
                    onPressed: _inviteBusy
                        ? null
                        : () => unawaited(
                              _completeCaregiverOnboarding(linkCode: true),
                            ),
                    style: FilledButton.styleFrom(
                      minimumSize: const Size.fromHeight(56),
                      shape: RoundedRectangleBorder(
                        borderRadius: AppDesignTokens.pillRadius,
                      ),
                    ),
                    child: _inviteBusy
                        ? const SizedBox.square(
                            dimension: 22,
                            child: CircularProgressIndicator(strokeWidth: 2.5),
                          )
                        : Text(l10n.linkNow),
                  ),
                  const SizedBox(height: 12),
                  TextButton(
                    onPressed: _inviteBusy
                        ? null
                        : () => unawaited(_completeCaregiverOnboarding()),
                    child: Text(l10n.skipForNow),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    if (_showNamePrompt) {
      return Scaffold(
        body: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(28),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    width: 76,
                    height: 76,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: colors.primary.withValues(alpha: 0.1),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.person_rounded,
                      size: 42,
                      color: colors.primary,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    l10n.enterYourName,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    l10n.enterYourNameSubtitle,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                  ),
                  const SizedBox(height: 28),
                  TextField(
                    controller: _nameController,
                    textInputAction: TextInputAction.done,
                    decoration: InputDecoration(
                      hintText: l10n.enterYourNameHint,
                      prefixIcon: const Icon(Icons.badge_outlined),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  const SizedBox(height: 24),
                  FilledButton(
                    onPressed: () async {
                      final enteredName = _nameController.text.trim();
                      if (enteredName.isNotEmpty) {
                        await getIt<SettingsCubit>().setUserName(enteredName);
                      }
                      if (mounted) setState(() => _showNamePrompt = false);
                    },
                    style: FilledButton.styleFrom(
                      minimumSize: const Size.fromHeight(56),
                      shape: RoundedRectangleBorder(
                        borderRadius: AppDesignTokens.pillRadius,
                      ),
                      textStyle: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    child: Text(l10n.continueLabel),
                  ),
                  const SizedBox(height: 10),
                  TextButton(
                    onPressed: () => setState(() => _showNamePrompt = false),
                    child: Text(l10n.skip),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    final pages = [
      _OnboardingPageData(
        title: l10n.onboardingAlarmTitle,
        description: l10n.onboardingAlarmDescription,
        icon: Icons.alarm_rounded,
      ),
      _OnboardingPageData(
        title: l10n.onboardingScheduleTitle,
        description: l10n.onboardingScheduleDescription,
        icon: Icons.medication_outlined,
      ),
      _OnboardingPageData(
        title: l10n.onboardingTrackTitle,
        description: l10n.onboardingTrackDescription,
        icon: Icons.checklist_rounded,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        actions: [
          TextButton.icon(
            onPressed: () => setState(() => _showLanguagePicker = true),
            icon: const Icon(Icons.language_rounded),
            label: Text(l10n.language),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        top: false,
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: pages.length,
                onPageChanged: (index) => setState(() => _currentPage = index),
                itemBuilder: (context, index) {
                  final item = pages[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(item.icon, size: 92, color: colors.primary),
                        const SizedBox(height: 32),
                        Text(
                          item.title,
                          style: Theme.of(context).textTheme.headlineMedium,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          item.description,
                          style: Theme.of(context).textTheme.bodyLarge,
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                pages.length,
                (index) => AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  height: 10,
                  width: _currentPage == index ? 26 : 10,
                  decoration: BoxDecoration(
                    color: _currentPage == index
                        ? colors.primary
                        : colors.outlineVariant,
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 16),
              child: FilledButton(
                onPressed: _isStarting
                    ? null
                    : () {
                        if (_currentPage < pages.length - 1) {
                          unawaited(
                            _pageController.nextPage(
                              duration: const Duration(milliseconds: 250),
                              curve: Curves.easeOut,
                            ),
                          );
                        } else {
                          unawaited(_finishOnboarding());
                        }
                      },
                style: FilledButton.styleFrom(
                  minimumSize: const Size.fromHeight(60),
                  shape: RoundedRectangleBorder(
                    borderRadius: AppDesignTokens.pillRadius,
                  ),
                  textStyle: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                ),
                child: _isStarting
                    ? const SizedBox.square(
                        dimension: 24,
                        child: CircularProgressIndicator(strokeWidth: 2.5),
                      )
                    : Text(
                        _currentPage == pages.length - 1
                            ? l10n.getStarted
                            : l10n.next,
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RoleSelectionCard extends StatelessWidget {
  const _RoleSelectionCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.accentColor,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String description;
  final Color accentColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Material(
      color: colors.surfaceContainerLowest,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: BorderSide(color: colors.outlineVariant),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(24),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: accentColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Icon(icon, size: 30, color: accentColor),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      description,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.arrow_forward_ios_rounded,
                size: 18,
                color: colors.onSurfaceVariant,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OnboardingPageData {
  const _OnboardingPageData({
    required this.title,
    required this.description,
    required this.icon,
  });

  final String title;
  final String description;
  final IconData icon;
}
