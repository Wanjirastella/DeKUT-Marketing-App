import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../main.dart';
import '../screens/login_screen.dart';
import '../screens/signup_screen.dart';
import '../theme/app_theme.dart';

class ProfileAvatarButton extends StatelessWidget {
  const ProfileAvatarButton({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        final user = snapshot.data ?? FirebaseAuth.instance.currentUser;
        final initials = _initialsForUser(user);

        return InkWell(
          onTap: () => _showProfileSheet(context, user),
          customBorder: const CircleBorder(),
          child: CircleAvatar(
            radius: 17,
            backgroundColor:
                isDark ? AppTheme.accentGold : Colors.white.withValues(alpha: 0.92),
            child: Text(
              initials,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w800,
                color: isDark ? AppTheme.darkBackground : AppTheme.primaryGreen,
              ),
            ),
          ),
        );
      },
    );
  }

  String _initialsForUser(User? user) {
    final display = user?.displayName?.trim();
    if (display != null && display.isNotEmpty) {
      final parts = display.split(RegExp(r'\s+')).where((p) => p.isNotEmpty).toList();
      if (parts.length >= 2) {
        return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
      }
      return parts.first[0].toUpperCase();
    }

    final email = user?.email?.trim();
    if (email != null && email.isNotEmpty) {
      return email[0].toUpperCase();
    }

    return 'G';
  }

  void _showProfileSheet(BuildContext context, User? initialUser) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    showModalBottomSheet<void>(
      context: context,
      backgroundColor: isDark ? AppTheme.darkSurface : Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetContext) {
        return StreamBuilder<User?>(
          stream: FirebaseAuth.instance.authStateChanges(),
          initialData: initialUser,
          builder: (context, snapshot) {
            final user = snapshot.data;
            final isGuest = user == null;

            return Padding(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 28),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 42,
                      height: 4,
                      decoration: BoxDecoration(
                        color: isDark ? Colors.white24 : Colors.grey.shade300,
                        borderRadius: BorderRadius.circular(999),
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 24,
                        backgroundColor: isGuest
                            ? AppTheme.accentGold.withValues(alpha: 0.2)
                            : AppTheme.primaryGreen.withValues(alpha: 0.14),
                        child: Icon(
                          isGuest ? Icons.person_outline_rounded : Icons.person_rounded,
                          color: isGuest ? AppTheme.accentGold : AppTheme.primaryGreen,
                          size: 26,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              isGuest
                                  ? 'Guest Browser'
                                  : (user.displayName?.trim().isNotEmpty == true
                                      ? user.displayName!.trim()
                                      : 'DeKUT Account'),
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w800,
                                color: isDark ? Colors.white : AppTheme.deepForestGreen,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              isGuest
                                  ? 'Browsing without an account. Register or log in anytime.'
                                  : (user.email ?? 'Signed in'),
                              style: TextStyle(
                                fontSize: 12.5,
                                color: isDark ? Colors.white70 : Colors.grey.shade600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  if (isGuest) ...[
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: () {
                          Navigator.of(sheetContext).pop();
                          Navigator.of(context).push(
                            MaterialPageRoute(builder: (_) => const SignupScreen()),
                          );
                        },
                        icon: const Icon(Icons.person_add_alt_1_rounded),
                        label: const Text('Create an Account'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              isDark ? AppTheme.emeraldAccent : AppTheme.primaryGreen,
                          foregroundColor:
                              isDark ? AppTheme.darkBackground : Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 13),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton.icon(
                        onPressed: () {
                          Navigator.of(sheetContext).pop();
                          Navigator.of(context).push(
                            MaterialPageRoute(builder: (_) => const LoginScreen()),
                          );
                        },
                        icon: const Icon(Icons.login_rounded),
                        label: const Text('Log In'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor:
                              isDark ? Colors.white : AppTheme.deepForestGreen,
                          side: BorderSide(
                            color: isDark ? AppTheme.accentGold : AppTheme.primaryGreen,
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 13),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                  ] else ...[
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: () async {
                          Navigator.of(sheetContext).popUntil((route) => route.isFirst);
                          DeKUTMarketingApp.openWelcome();
                          await FirebaseAuth.instance.signOut();
                        },
                        icon: const Icon(Icons.logout_rounded),
                        label: const Text('Log out'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppTheme.crimsonAccent,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 13),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            );
          },
        );
      },
    );
  }
}