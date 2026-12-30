// ignore_for_file: use_build_context_synchronously
import 'package:flutter/material.dart';
import 'package:scripta/common_functions/show_error_dialog.dart';
import 'package:scripta/common_functions/show_language_dialog.dart';
import 'package:scripta/constants/routes.dart';
import 'package:scripta/l10n/app_localizations.dart';
import 'package:scripta/sevices/auth/auth_exceptions.dart';
import 'package:scripta/sevices/auth/auth_service.dart';
import 'package:scripta/sevices/local_storage_service.dart';
import 'package:scripta/views/register_view.dart';
import 'package:scripta/widgets/crypt_altar_auth_layout.dart';

class LoginView extends StatefulWidget {
  final AuthService? authService;

  const LoginView({super.key, this.authService});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  late final TextEditingController _email;
  late final TextEditingController _password;
  bool _obscurePassword = true;
  bool _isSubmitting = false;

  AuthService get _auth => widget.authService ?? AuthService.firebase();

  @override
  void initState() {
    _email = TextEditingController();
    _password = TextEditingController();
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkLanguagePreference();
    });
  }

  Future<void> _checkLanguagePreference() async {
    final savedLocale = await LocalStorageService.getCachedLocale();
    if (savedLocale == null && mounted) {
      showLanguageDialog(context);
    }
  }

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  String _mapAuthError(AppLocalizations l10n, Object error) {
    if (error is UserNotFoundAuthException) {
      return l10n.errorUserNotFound;
    } else if (error is WrongPasswordAuthException) {
      return l10n.errorWrongCredentials;
    } else if (error is InvalidEmailAuthException) {
      return l10n.errorInvalidEmail;
    } else if (error is TooManyRequestsAuthException) {
      return l10n.errorTooManyRequests;
    } else if (error is NetworkRequestFailedAuthException) {
      return l10n.errorNetworkFailed;
    } else if (error is AccountExistsWithDifferentCredentialAuthException) {
      return l10n.errorAccountExistsDifferentCredential;
    }
    return l10n.errorAuthError;
  }

  Future<void> _handleEmailLogin() async {
    final l10n = AppLocalizations.of(context)!;
    final email = _email.text.trim();
    final password = _password.text;

    if (email.isEmpty) {
      await showErrorDialog(context, l10n.errorEmptyEmail);
      return;
    }
    if (password.isEmpty) {
      await showErrorDialog(context, l10n.errorEmptyPassword);
      return;
    }

    setState(() => _isSubmitting = true);
    try {
      await _auth.logIn(email: email, password: password);
      if (mounted) {
        Navigator.of(
          context,
        ).pushNamedAndRemoveUntil(mainMenuRoute, (route) => false);
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isSubmitting = false);
        await showErrorDialog(context, _mapAuthError(l10n, e));
      }
    } finally {
      if (mounted && _isSubmitting) {
        setState(() => _isSubmitting = false);
      }
    }
  }

  Future<void> _handleGoogleLogin() async {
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
        await showErrorDialog(context, _mapAuthError(l10n, e));
      }
    } finally {
      if (mounted && _isSubmitting) {
        setState(() => _isSubmitting = false);
      }
    }
  }

  Future<void> _showForgotPasswordDialog() async {
    final l10n = AppLocalizations.of(context)!;
    final resetController = TextEditingController(text: _email.text.trim());

    final submittedEmail = await showDialog<String>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: const Color(0xFF120E0B),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: const BorderSide(color: CryptAltarColors.copper, width: 1.5),
          ),
          title: Text(
            l10n.resetPasswordTitle,
            style: const TextStyle(
              color: CryptAltarColors.amber,
              fontWeight: FontWeight.bold,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                l10n.resetPasswordDescription,
                style: const TextStyle(
                  color: CryptAltarColors.parchment,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: resetController,
                keyboardType: TextInputType.emailAddress,
                style: const TextStyle(color: CryptAltarColors.parchment),
                decoration: buildCryptInputDecoration(
                  label: l10n.email,
                  hint: l10n.enterEmailHint,
                  prefixIcon: Icons.email_outlined,
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: Text(
                l10n.cancel,
                style: const TextStyle(color: CryptAltarColors.muted),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: CryptAltarColors.copper,
                foregroundColor: CryptAltarColors.obsidian,
              ),
              onPressed: () =>
                  Navigator.of(dialogContext).pop(resetController.text.trim()),
              child: Text(
                l10n.sendResetLink,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ],
        );
      },
    );

    resetController.dispose();
    if (submittedEmail == null || !mounted) return;
    if (submittedEmail.isEmpty) {
      await showErrorDialog(context, l10n.errorEmptyEmail);
      return;
    }

    setState(() => _isSubmitting = true);
    try {
      await _auth.sendPasswordReset(email: submittedEmail);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: const Color(0xFF1F3322),
            content: Text(
              l10n.passwordResetSent,
              style: const TextStyle(color: CryptAltarColors.parchment),
            ),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isSubmitting = false);
        await showErrorDialog(context, _mapAuthError(l10n, e));
      }
    } finally {
      if (mounted && _isSubmitting) {
        setState(() => _isSubmitting = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return CryptAltarAuthLayout(
      logoHeight: 126,
      sheetChild: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CryptGoogleTopButton(
            label: l10n.quickGoogleSignIn,
            enabled: !_isSubmitting,
            onPressed: _handleGoogleLogin,
          ),
          const SizedBox(height: 16),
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
          const SizedBox(height: 16),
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
            onSubmitted: (_) => _handleEmailLogin(),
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
          const SizedBox(height: 6),
          Row(
            children: [
              Expanded(
                child: Text(
                  l10n.sessionKeptHint,
                  style: const TextStyle(
                    color: CryptAltarColors.muted,
                    fontSize: 12,
                  ),
                ),
              ),
              TextButton(
                style: TextButton.styleFrom(
                  minimumSize: const Size(48, 44),
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                ),
                onPressed: _isSubmitting ? null : _showForgotPasswordDialog,
                child: Text(
                  l10n.forgotPassword,
                  style: const TextStyle(
                    color: CryptAltarColors.amber,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          CryptPrimaryFlameButton(
            label: l10n.login,
            isLoading: _isSubmitting,
            onPressed: _handleEmailLogin,
          ),
          const SizedBox(height: 12),
          Center(
            child: TextButton(
              style: TextButton.styleFrom(minimumSize: const Size(48, 44)),
              onPressed: _isSubmitting
                  ? null
                  : () {
                      Navigator.of(context).pushAndRemoveUntil(
                        buildCryptAltarRoute(
                          RegisterView(authService: widget.authService),
                          routeName: registerRoute,
                        ),
                        (route) => false,
                      );
                    },
              child: Text(
                l10n.notRegisteredYet,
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
