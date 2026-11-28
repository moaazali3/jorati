import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:medication_reminder/app/injection.dart';
import 'package:medication_reminder/app/router.dart';
import 'package:medication_reminder/app/theme.dart';
import 'package:medication_reminder/features/settings/presentation/cubit/settings_cubit.dart';
import 'package:medication_reminder/l10n/app_localizations.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: getIt<SettingsCubit>(),
      child: BlocBuilder<SettingsCubit, SettingsState>(
        builder: (context, settingsState) {
          return MaterialApp.router(
            routerConfig: router,
            debugShowCheckedModeBanner: false,
            locale: settingsState.locale,
            themeMode: settingsState.themeMode,
            themeAnimationDuration: const Duration(milliseconds: 280),
            themeAnimationCurve: Curves.easeOutCubic,
            theme: AppTheme.lightThemeFor(settingsState.locale),
            darkTheme: AppTheme.darkThemeFor(settingsState.locale),
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: AppLocalizations.supportedLocales,
            onGenerateTitle: (context) =>
                AppLocalizations.of(context)!.appTitle,
          );
        },
      ),
    );
  }
}
