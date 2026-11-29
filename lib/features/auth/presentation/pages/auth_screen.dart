import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medication_reminder/app/design_tokens.dart';
import 'package:medication_reminder/app/injection.dart';
import 'package:medication_reminder/features/settings/presentation/cubit/settings_cubit.dart';
import 'package:medication_reminder/features/sync/data/datasources/remote_data_source.dart';
import 'package:medication_reminder/l10n/app_localizations.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({
    this.initialRegister = false,
    super.key,
  });

  final bool initialRegister;

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  late bool _isRegister;
  bool _obscurePassword = true;
  bool _submitting = false;
  late AppUserRole _selectedRole;

  @override
  void initState() {
    super.initState();
    _isRegister = widget.initialRegister;
    _selectedRole = getIt.isRegistered<SettingsCubit>()
        ? getIt<SettingsCubit>().state.userRole
        : AppUserRole.patient;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final l10n = AppLocalizations.of(context)!;
    final email = _emailController.text.trim();
    final password = _passwordController.text;
    final fullName = _nameController.text.trim();
    final phone = _phoneController.text.trim();

    setState(() => _submitting = true);
    try {
      final ds = getIt<RemoteDataSource>();
      if (_isRegister) {
        await ds.register(
          email: email,
          password: password,
          fullName: fullName,
          phoneNumber: phone.isEmpty ? null : phone,
        );
        if (getIt.isRegistered<SettingsCubit>()) {
          final settings = getIt<SettingsCubit>();
          await settings.setUserName(fullName);
          await settings.setUserRole(_selectedRole);
        }
      } else {
        final data = await ds.login(email, password);
        final serverName = data['fullName']?.toString().trim() ?? '';
        if (serverName.isNotEmpty && getIt.isRegistered<SettingsCubit>()) {
          await getIt<SettingsCubit>().setUserName(serverName);
        }
      }

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.authSuccessMessage),
          backgroundColor: Theme.of(context).colorScheme.primary,
        ),
      );
      if (context.canPop()) {
        context.pop(true);
      } else {
        context.go(
          _selectedRole == AppUserRole.caregiver ? '/caregivers' : '/home',
        );
      }
    } on Exception catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(error.toString().replaceFirst('Exception: ', '')),
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(_isRegister ? l10n.createAccountLabel : l10n.signInLabel),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Mode Switcher (Sign In / Create Account)
                    SegmentedButton<bool>(
                      segments: [
                        ButtonSegment<bool>(
                          value: false,
                          icon: const Icon(Icons.login_rounded),
                          label: Text(l10n.signInLabel),
                        ),
                        ButtonSegment<bool>(
                          value: true,
                          icon: const Icon(Icons.person_add_alt_1_rounded),
                          label: Text(l10n.createAccountLabel),
                        ),
                      ],
                      selected: {_isRegister},
                      onSelectionChanged: _submitting
                          ? null
                          : (selection) => setState(() {
                                _isRegister = selection.first;
                              }),
                    ),
                    const SizedBox(height: 24),

                    // Brand Header Card
                    Card(
                      color: colors.surfaceContainerLow,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(24),
                        side: BorderSide(color: colors.outlineVariant),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          children: [
                            Container(
                              width: 64,
                              height: 64,
                              decoration: BoxDecoration(
                                color: colors.primaryContainer,
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                _isRegister
                                    ? Icons.person_add_rounded
                                    : Icons.verified_user_rounded,
                                size: 32,
                                color: colors.primary,
                              ),
                            ),
                            const SizedBox(height: 14),
                            Text(
                              _isRegister
                                  ? l10n.createAccountLabel
                                  : l10n.authWelcomeBackTitle,
                              textAlign: TextAlign.center,
                              style: Theme.of(context)
                                  .textTheme
                                  .headlineSmall
                                  ?.copyWith(fontWeight: FontWeight.w800),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              _isRegister
                                  ? l10n.authCreateAccountSubtitle
                                  : l10n.authWelcomeBackSubtitle,
                              textAlign: TextAlign.center,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(color: colors.onSurfaceVariant),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Register-only fields
                    if (_isRegister) ...[
                      TextFormField(
                        controller: _nameController,
                        textInputAction: TextInputAction.next,
                        decoration: InputDecoration(
                          labelText: l10n.fullNameLabel,
                          prefixIcon: const Icon(Icons.person_outline_rounded),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        validator: (value) {
                          if (_isRegister &&
                              (value == null || value.trim().isEmpty)) {
                            return l10n.validationNameRequired;
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 14),
                      TextFormField(
                        controller: _phoneController,
                        keyboardType: TextInputType.phone,
                        textInputAction: TextInputAction.next,
                        decoration: InputDecoration(
                          labelText: l10n.phoneOptionalLabel,
                          prefixIcon: const Icon(Icons.phone_outlined),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),
                      Text(
                        l10n.accountRole,
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                      ),
                      const SizedBox(height: 8),
                      SegmentedButton<AppUserRole>(
                        segments: [
                          ButtonSegment<AppUserRole>(
                            value: AppUserRole.patient,
                            icon: const Icon(Icons.medication_rounded),
                            label: Text(l10n.rolePatientTitle),
                          ),
                          ButtonSegment<AppUserRole>(
                            value: AppUserRole.caregiver,
                            icon: const Icon(Icons.people_alt_rounded),
                            label: Text(l10n.roleCaregiverTitle),
                          ),
                        ],
                        selected: {_selectedRole},
                        onSelectionChanged: _submitting
                            ? null
                            : (selection) => setState(() {
                                  _selectedRole = selection.first;
                                }),
                      ),
                      const SizedBox(height: 16),
                    ],

                    // Email
                    TextFormField(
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
                      validator: (value) {
                        final v = value?.trim() ?? '';
                        if (v.isEmpty || !v.contains('@') || !v.contains('.')) {
                          return l10n.validationEmailInvalid;
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 14),

                    // Password
                    TextFormField(
                      controller: _passwordController,
                      obscureText: _obscurePassword,
                      textInputAction: TextInputAction.done,
                      onFieldSubmitted: (_) => unawaited(_submit()),
                      decoration: InputDecoration(
                        labelText: l10n.passwordLabel,
                        prefixIcon: const Icon(Icons.lock_outline_rounded),
                        suffixIcon: IconButton(
                          icon: Icon(
                            _obscurePassword
                                ? Icons.visibility_outlined
                                : Icons.visibility_off_outlined,
                          ),
                          onPressed: () => setState(
                            () => _obscurePassword = !_obscurePassword,
                          ),
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.length < 6) {
                          return l10n.validationPasswordTooShort;
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 24),

                    // Primary Action Pill Button
                    FilledButton(
                      onPressed: _submitting ? null : () => unawaited(_submit()),
                      style: FilledButton.styleFrom(
                        minimumSize: const Size.fromHeight(
                          AppDesignTokens.minTouchTargetSize,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: AppDesignTokens.pillRadius,
                        ),
                      ),
                      child: _submitting
                          ? const SizedBox.square(
                              dimension: 22,
                              child: CircularProgressIndicator(strokeWidth: 2.5),
                            )
                          : Text(
                              _isRegister
                                  ? l10n.createAccountLabel
                                  : l10n.signInLabel,
                            ),
                    ),
                    const SizedBox(height: 12),

                    TextButton(
                      onPressed: _submitting
                          ? null
                          : () => setState(() => _isRegister = !_isRegister),
                      child: Text(
                        _isRegister
                            ? l10n.haveAccountSignIn
                            : l10n.noAccountCreate,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
