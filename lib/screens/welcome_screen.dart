import 'package:flutter/material.dart';
import '../main.dart';
import '../theme/app_theme.dart';
import '../widgets/theme_toggle_button.dart';
import 'login_screen.dart';
import 'signup_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  static const Color primaryGreen = AppTheme.primaryGreen;
  static const Color deepForestGreen = AppTheme.deepForestGreen;
  static const Color accentGold = AppTheme.accentGold;
  static const Color emeraldAccent = AppTheme.emeraldAccent;
  static const Color crimsonAccent = AppTheme.crimsonAccent;
  static const Color academicBlue = AppTheme.academicBlue;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final titleColor = isDark ? Colors.white : deepForestGreen;
    final highlightColor = isDark ? accentGold : primaryGreen;
    final bodyColor = isDark ? Colors.white70 : Colors.grey.shade700;
    final subtleColor = isDark
        ? accentGold.withValues(alpha: 0.9)
        : deepForestGreen.withValues(alpha: 0.85);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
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
              padding: const EdgeInsets.fromLTRB(28, 8, 28, 24),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 440),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Center(
                      child: Container(
                        width: double.infinity,
                        constraints: const BoxConstraints(maxWidth: 280),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 18,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: isDark
                                ? accentGold
                                : primaryGreen.withValues(alpha: 0.25),
                            width: 1.8,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: isDark
                                  ? Colors.black.withValues(alpha: 0.45)
                                  : primaryGreen.withValues(alpha: 0.12),
                              blurRadius: 20,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Image.asset(
                              'assets/images/logo.png',
                              height: 76,
                              fit: BoxFit.contain,
                              errorBuilder: (context, error, stackTrace) {
                                return const Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.school_rounded,
                                      size: 38,
                                      color: primaryGreen,
                                    ),
                                    SizedBox(width: 10),
                                    Text(
                                      'DeKUT',
                                      style: TextStyle(
                                        fontSize: 22,
                                        fontWeight: FontWeight.bold,
                                        color: primaryGreen,
                                      ),
                                    ),
                                  ],
                                );
                              },
                            ),
                            const SizedBox(height: 12),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(999),
                              child: const Row(
                                children: [
                                  Expanded(
                                    child: ColoredBox(
                                      color: primaryGreen,
                                      child: SizedBox(height: 4),
                                    ),
                                  ),
                                  Expanded(
                                    child: ColoredBox(
                                      color: accentGold,
                                      child: SizedBox(height: 4),
                                    ),
                                  ),
                                  Expanded(
                                    child: ColoredBox(
                                      color: crimsonAccent,
                                      child: SizedBox(height: 4),
                                    ),
                                  ),
                                  Expanded(
                                    child: ColoredBox(
                                      color: academicBlue,
                                      child: SizedBox(height: 4),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 28),

                    Text(
                      'Welcome to',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 18,
                        color: titleColor,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 4),

                    Text(
                      'DeKUT Marketing',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: highlightColor,
                      ),
                    ),
                    const SizedBox(height: 14),

                    Text(
                      'Discover your future. Explore courses, '
                      'find your interests, and take the next step '
                      'toward joining Dedan Kimathi University of Technology.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14,
                        height: 1.6,
                        color: bodyColor,
                      ),
                    ),
                    const SizedBox(height: 22),

                    Wrap(
                      alignment: WrapAlignment.center,
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        _brandPill('Technology', primaryGreen, isDark),
                        _brandPill('Innovation', accentGold, isDark),
                        _brandPill('Excellence', crimsonAccent, isDark),
                        _brandPill('Leadership', academicBlue, isDark),
                      ],
                    ),
                    const SizedBox(height: 28),

                    SizedBox(
                      height: 54,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const LoginScreen(),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: isDark ? emeraldAccent : primaryGreen,
                          foregroundColor: isDark
                              ? AppTheme.darkBackground
                              : Colors.white,
                          side: const BorderSide(
                            color: accentGold,
                            width: 1.2,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                          elevation: 2,
                        ),
                        child: const Text(
                          'Log In',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),

                    SizedBox(
                      height: 54,
                      child: OutlinedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const SignupScreen(),
                            ),
                          );
                        },
                        style: OutlinedButton.styleFrom(
                          foregroundColor: isDark ? accentGold : deepForestGreen,
                          side: BorderSide(
                            color: isDark ? accentGold : primaryGreen,
                            width: 1.6,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: const Text(
                          'Create an Account',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),

                    TextButton.icon(
                      onPressed: () {
                        DeKUTMarketingApp.enterAppAsGuest();
                        Navigator.of(context).popUntil((route) => route.isFirst);
                      },
                      icon: Icon(
                        Icons.explore_outlined,
                        size: 18,
                        color: highlightColor,
                      ),
                      label: Text(
                        'Browse Without an Account',
                        style: TextStyle(
                          fontSize: 14.5,
                          fontWeight: FontWeight.w700,
                          color: highlightColor,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),

                    Container(
                      padding: const EdgeInsets.symmetric(
                        vertical: 8,
                        horizontal: 14,
                      ),
                      decoration: BoxDecoration(
                        color: isDark
                            ? AppTheme.darkSurface.withValues(alpha: 0.85)
                            : accentGold.withValues(alpha: 0.16),
                        borderRadius: BorderRadius.circular(999),
                        border: Border.all(
                          color: accentGold.withValues(alpha: 0.55),
                        ),
                      ),
                      child: Text(
                        'YOUR FUTURE STARTS HERE',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 11,
                          letterSpacing: 2,
                          fontWeight: FontWeight.w700,
                          color: subtleColor,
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
    );
  }

  Widget _brandPill(String label, Color color, bool isDark) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: isDark ? 0.18 : 0.10),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: color.withValues(alpha: 0.55)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 7,
            height: 7,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
              color: isDark ? Colors.white : deepForestGreen,
            ),
          ),
        ],
      ),
    );
  }
}