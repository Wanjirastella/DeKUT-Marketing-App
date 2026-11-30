import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../main.dart';
import '../theme/app_theme.dart';
import '../widgets/theme_toggle_button.dart';
import 'login_screen.dart';

class EmailVerificationScreen extends StatefulWidget {
  final String email;

  const EmailVerificationScreen({
    super.key,
    required this.email,
  });

  @override
  State<EmailVerificationScreen> createState() =>
      _EmailVerificationScreenState();
}

class _EmailVerificationScreenState extends State<EmailVerificationScreen> {
  static const primaryGreen = AppTheme.primaryGreen;
  static const deepForestGreen = AppTheme.deepForestGreen;
  static const accentGold = AppTheme.accentGold;
  static const emeraldAccent = AppTheme.emeraldAccent;
  static const crimsonAccent = AppTheme.crimsonAccent;

  bool _isChecking = false;
  bool _isResending = false;

  void _showMessage(String message, {bool isError = false}) {
    if (!mounted) return;

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: isError ? crimsonAccent : deepForestGreen,
        ),
      );
  }

  Future<void> _goToLogin() async {
    await FirebaseAuth.instance.signOut();
    DeKUTMarketingApp.openWelcome();

    if (!mounted) return;

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (_) => const LoginScreen(),
      ),
      (route) => false,
    );
  }

  Future<void> _checkVerification() async {
    setState(() {
      _isChecking = true;
    });

    try {
      final user = FirebaseAuth.instance.currentUser;

      if (user == null) {
        _showMessage(
          'Your session has expired. Please log in again.',
          isError: true,
        );
        return;
      }

      await user.reload();

      final refreshedUser = FirebaseAuth.instance.currentUser;

      if (refreshedUser != null && refreshedUser.emailVerified) {
        if (!mounted) return;

        _showMessage('Email verified successfully! Please sign in.');
        await _goToLogin();
      } else {
        _showMessage(
          'Your email is not verified yet. '
          'Check your inbox and try again.',
        );
      }
    } on FirebaseAuthException catch (e) {
      if (!mounted) return;

      _showMessage(
        e.message ?? 'Could not check verification status.',
        isError: true,
      );
    } catch (_) {
      if (!mounted) return;

      _showMessage(
        'Something went wrong. Please try again.',
        isError: true,
      );
    } finally {
      if (mounted) {
        setState(() {
          _isChecking = false;
        });
      }
    }
  }

  Future<void> _resendVerificationEmail() async {
    setState(() {
      _isResending = true;
    });

    try {
      final user = FirebaseAuth.instance.currentUser;

      if (user == null) {
        _showMessage(
          'Please return to login and sign in again.',
          isError: true,
        );
        return;
      }

      await user.reload();

      final refreshedUser = FirebaseAuth.instance.currentUser;

      if (refreshedUser == null) {
        _showMessage(
          'Please return to login and sign in again.',
          isError: true,
        );
        return;
      }

      if (refreshedUser.emailVerified) {
        _showMessage('Your email is already verified. Please log in.');
        return;
      }

      debugPrint('Sending verification email to: ${refreshedUser.email}');
      await refreshedUser.sendEmailVerification();
      debugPrint('Firebase accepted the verification email request.');

      if (!mounted) return;

      _showMessage(
        'Verification email sent! Check your inbox and spam folder.',
      );
    } on FirebaseAuthException catch (e) {
      if (!mounted) return;

      String message;
      switch (e.code) {
        case 'too-many-requests':
          message = 'Please wait before requesting another email.';
          break;
        case 'network-request-failed':
          message = 'Check your internet connection and try again.';
          break;
        default:
          message = e.message ?? 'Could not resend the verification email.';
      }

      _showMessage(message, isError: true);
    } catch (_) {
      if (!mounted) return;

      _showMessage(
        'Something went wrong. Please try again.',
        isError: true,
      );
    } finally {
      if (mounted) {
        setState(() {
          _isResending = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final titleColor = isDark ? Colors.white : deepForestGreen;
    final bodyColor = isDark ? Colors.white70 : Colors.grey.shade700;
    final emailColor = isDark ? accentGold : primaryGreen;

    return PopScope(
      canPop: false,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          scrolledUnderElevation: 0,
          automaticallyImplyLeading: false,
          actions: [
            ThemeToggleButton(
              iconColor: isDark ? accentGold : deepForestGreen,
            ),
            const SizedBox(width: 8),
          ],
        ),
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: isDark
                  ? const [
                      Color(0xFF0E2118),
                      AppTheme.darkBackground,
                    ]
                  : const [
                      Color(0xFFE5F1EA),
                      AppTheme.surfaceLight,
                    ],
            ),
          ),
          child: SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 440),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Center(
                        child: Container(
                          width: 110,
                          height: 110,
                          decoration: BoxDecoration(
                            color: primaryGreen.withValues(alpha: 0.12),
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: isDark
                                  ? accentGold.withValues(alpha: 0.6)
                                  : primaryGreen.withValues(alpha: 0.25),
                            ),
                          ),
                          child: Icon(
                            Icons.mark_email_unread_outlined,
                            size: 56,
                            color: emailColor,
                          ),
                        ),
                      ),
                      const SizedBox(height: 28),
                      Text(
                        'Verify Your Email',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: titleColor,
                        ),
                      ),
                      const SizedBox(height: 14),
                      Text(
                        'We have sent a verification link to:',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 15,
                          color: bodyColor,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        widget.email,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: emailColor,
                        ),
                      ),
                      const SizedBox(height: 18),
                      Text(
                        'Open your email and click the verification '
                        'link. If you cannot find it, check your '
                        'spam or junk folder.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 14,
                          height: 1.6,
                          color: bodyColor,
                        ),
                      ),
                      const SizedBox(height: 32),
                      ElevatedButton(
                        onPressed: _isChecking || _isResending
                            ? null
                            : _checkVerification,
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              isDark ? emeraldAccent : primaryGreen,
                          foregroundColor: isDark
                              ? AppTheme.darkBackground
                              : Colors.white,
                          side: const BorderSide(
                            color: accentGold,
                            width: 1.2,
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: _isChecking
                            ? SizedBox(
                                height: 22,
                                width: 22,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2.5,
                                  color: isDark
                                      ? AppTheme.darkBackground
                                      : Colors.white,
                                ),
                              )
                            : const Text(
                                "I've Verified My Email",
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                      ),
                      const SizedBox(height: 14),
                      OutlinedButton.icon(
                        onPressed: _isChecking || _isResending
                            ? null
                            : _resendVerificationEmail,
                        icon: _isResending
                            ? SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: emailColor,
                                ),
                              )
                            : Icon(
                                Icons.refresh,
                                color: emailColor,
                              ),
                        label: Text(
                          _isResending
                              ? 'Sending...'
                              : 'Resend Verification Email',
                        ),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: emailColor,
                          padding: const EdgeInsets.symmetric(vertical: 15),
                          side: BorderSide(
                            color: isDark ? accentGold : primaryGreen,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                      ),
                      const SizedBox(height: 18),
                      TextButton(
                        onPressed:
                            _isChecking || _isResending ? null : _goToLogin,
                        child: Text(
                          'Back to Login',
                          style: TextStyle(
                            color: titleColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}