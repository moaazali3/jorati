import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medication_reminder/app/injection.dart';
import 'package:medication_reminder/core/notifications/notification_service.dart';
import 'package:medication_reminder/features/schedule/domain/usecases/reminder_planner.dart';
import 'package:medication_reminder/features/settings/presentation/cubit/settings_cubit.dart';
import 'package:medication_reminder/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  bool _showLanguagePicker = true;
  bool _isStarting = false;

  Future<void> _chooseLanguage(String languageCode) async {
    await getIt<SettingsCubit>().setLanguage(languageCode);
    if (mounted) setState(() => _showLanguagePicker = false);
  }

  Future<void> _finishOnboarding() async {
    final l10n = AppLocalizations.of(context)!;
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
                      textStyle: const TextStyle(fontSize: 21),
                    ),
                  ),
                  const SizedBox(height: 12),
                  OutlinedButton.icon(
                    onPressed: () => unawaited(_chooseLanguage('en')),
                    icon: const Icon(Icons.language_rounded),
                    label: const Text('English'),
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size.fromHeight(64),
                      textStyle: const TextStyle(fontSize: 21),
                    ),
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
                  textStyle: const TextStyle(
                    fontSize: 19,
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
