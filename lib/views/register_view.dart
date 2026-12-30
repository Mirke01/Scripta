// ignore_for_file: use_build_context_synchronously
import 'package:flutter/material.dart';
import 'package:scripta/common_functions/show_error_dialog.dart';
import 'package:scripta/constants/routes.dart';
import 'package:scripta/l10n/app_localizations.dart';
import 'package:scripta/sevices/auth/auth_exceptions.dart';
import 'package:scripta/sevices/auth/auth_service.dart';
import 'package:scripta/views/login_view.dart';
import 'package:scripta/widgets/crypt_altar_auth_layout.dart';

class RegisterView extends StatefulWidget {
  final AuthService? authService;

  const RegisterView({super.key, this.authService});

  @override
  State<RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<RegisterView> {
  late final TextEditingController _email;
  late final TextEditingController _password;
  late final TextEditingController _confirmPassword;
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  bool _isSubmitting = false;

  AuthService get _auth => widget.authService ?? AuthService.firebase();

  @override
  void initState() {
    _email = TextEditingController();
    _password = TextEditingController()..addListener(_onPasswordChanged);
    _confirmPassword = TextEditingController();
    super.initState();
  }

  void _onPasswordChanged() {
    if (mounted) {
      setState(() {});
    }
  }

  @override
  void dispose() {
    _password.removeListener(_onPasswordChanged);
    _email.dispose();
    _password.dispose();
    _confirmPassword.dispose();
    super.dispose();
  }

  int _computePasswordTier(String value) {
    if (value.isEmpty) return 0;
    if (value.length < 6) return 1;
    final hasDigitOrSymbol = RegExp(r'[0-9!@#\$%\^&\*\-_]').hasMatch(value);
    if (value.length >= 9 && hasDigitOrSymbol) return 3;
    return 2;
  }

  String _mapRegisterError(AppLocalizations l10n, Object error) {
    if (error is WeakPasswordAuthException) {
      return l10n.errorWeakPassword;
    } else if (error is EmailAlreadyInUseAuthException) {
      return l10n.errorEmailAlreadyInUse;
    } else if (error is InvalidEmailAuthException) {
      return l10n.errorInvalidEmail;
    } else if (error is TooManyRequestsAuthException) {
      return l10n.errorTooManyRequests;
    } else if (error is NetworkRequestFailedAuthException) {
      return l10n.errorNetworkFailed;
    } else if (error is AccountExistsWithDifferentCredentialAuthException) {
      return l10n.errorAccountExistsDifferentCredential;
    }
    return l10n.errorFailedToRegister;
  }

  Future<void> _handleRegister() async {
    final l10n = AppLocalizations.of(context)!;
    final email = _email.text.trim();
    final password = _password.text;
    final confirmPassword = _confirmPassword.text;

    if (email.isEmpty) {
      await showErrorDialog(context, l10n.errorEmptyEmail);
      return;
    }
    if (password.isEmpty) {
      await showErrorDialog(context, l10n.errorEmptyPassword);
      return;
    }
    if (password != confirmPassword) {
      await showErrorDialog(context, l10n.errorPasswordsDoNotMatch);
      return;
    }

    setState(() => _isSubmitting = true);
    try {
      await _auth.createUser(email: email, password: password);
      if (mounted) {
        Navigator.of(
          context,
        ).pushNamedAndRemoveUntil(mainMenuRoute, (route) => false);
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isSubmitting = false);
        await showErrorDialog(context, _mapRegisterError(l10n, e));
      }
    } finally {
      if (mounted && _isSubmitting) {
        setState(() => _isSubmitting = false);
      }
    }
  }

  Future<void> _handleGoogleRegister() async {
    final l10n = AppLocalizations.of(context)!;
    setState(() => _isSubmitting = true);
    try {
      final user = await _auth.logInWithGoogle();
      if (user != null && mounted) {
        Navigator.of(
          context,
        ).pushNamedAndRemoveUntil(mainMenuRoute, (route) => false);
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isSubmitting = false);
        await showErrorDialog(context, _mapRegisterError(l10n, e));
      }
    } finally {
      if (mounted && _isSubmitting) {
        setState(() => _isSubmitting = false);
      }
    }
  }

  Widget _buildSealStrengthBar(AppLocalizations l10n) {
    final tier = _computePasswordTier(_password.text);
    if (tier == 0) return const SizedBox(height: 14);

    final tierLabel = switch (tier) {
      1 => l10n.passwordStrengthWeak,
      2 => l10n.passwordStrengthMedium,
      _ => l10n.passwordStrengthStrong,
    };
    final activeColor = switch (tier) {
      1 => const Color(0xFFD9534F),
      2 => CryptAltarColors.copper,
      _ => CryptAltarColors.amber,
    };

    return Padding(
      padding: const EdgeInsets.only(top: 10, bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                l10n.passwordStrengthLabel,
                style: const TextStyle(
                  color: CryptAltarColors.muted,
                  fontSize: 11.5,
                ),
              ),
              Text(
                tierLabel,
                style: TextStyle(
                  color: activeColor,
                  fontSize: 11.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Row(
            children: List.generate(3, (index) {
              final isLit = index < tier;
              return Expanded(
                child: Container(
                  height: 4,
                  margin: EdgeInsetsDirectional.only(end: index < 2 ? 6 : 0),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4),
                    color: isLit
                        ? activeColor
                        : Colors.white.withValues(alpha: 0.09),
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return CryptAltarAuthLayout(
      logoHeight: 108,
      sheetChild: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CryptGoogleTopButton(
            label: l10n.quickGoogleSignIn,
            enabled: !_isSubmitting,
            onPressed: _handleGoogleRegister,
          ),
          const SizedBox(height: 14),
          Text(
            l10n.orViaEmail.toUpperCase(),
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: CryptAltarColors.muted,
              fontSize: 11,
              fontWeight: FontWeight.w600,
              letterSpacing: 1.4,
            ),
          ),
          const SizedBox(height: 14),
          TextField(
            controller: _email,
            enabled: !_isSubmitting,
            enableSuggestions: false,
            autocorrect: false,
            keyboardType: TextInputType.emailAddress,
            style: const TextStyle(color: CryptAltarColors.parchment),
            decoration: buildCryptInputDecoration(
              label: l10n.email,
              hint: l10n.enterEmailHint,
              prefixIcon: Icons.email_outlined,
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _password,
            enabled: !_isSubmitting,
            obscureText: _obscurePassword,
            enableSuggestions: false,
            autocorrect: false,
            style: const TextStyle(color: CryptAltarColors.parchment),
            decoration: buildCryptInputDecoration(
              label: l10n.password,
              hint: l10n.enterPasswordHint,
              prefixIcon: Icons.lock_outline,
              suffixIcon: IconButton(
                icon: Icon(
                  _obscurePassword
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                  color: CryptAltarColors.copper,
                ),
                onPressed: () =>
                    setState(() => _obscurePassword = !_obscurePassword),
              ),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _confirmPassword,
            enabled: !_isSubmitting,
            obscureText: _obscureConfirmPassword,
            enableSuggestions: false,
            autocorrect: false,
            onSubmitted: (_) => _handleRegister(),
            style: const TextStyle(color: CryptAltarColors.parchment),
            decoration: buildCryptInputDecoration(
              label: l10n.confirmPassword,
              hint: l10n.confirmPasswordHint,
              prefixIcon: Icons.verified_user_outlined,
              suffixIcon: IconButton(
                icon: Icon(
                  _obscureConfirmPassword
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                  color: CryptAltarColors.copper,
                ),
                onPressed: () => setState(
                  () => _obscureConfirmPassword = !_obscureConfirmPassword,
                ),
              ),
            ),
          ),
          _buildSealStrengthBar(l10n),
          CryptPrimaryFlameButton(
            label: l10n.register,
            isLoading: _isSubmitting,
            onPressed: _handleRegister,
          ),
          const SizedBox(height: 10),
          Center(
            child: TextButton(
              style: TextButton.styleFrom(minimumSize: const Size(48, 44)),
              onPressed: _isSubmitting
                  ? null
                  : () {
                      Navigator.of(context).pushAndRemoveUntil(
                        buildCryptAltarRoute(
                          LoginView(authService: widget.authService),
                          routeName: loginRoute,
                        ),
                        (route) => false,
                      );
                    },
              child: Text(
                l10n.alreadyRegistered,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: CryptAltarColors.amber,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
