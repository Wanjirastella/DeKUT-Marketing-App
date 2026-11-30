import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../widgets/profile_sheet.dart';
import '../widgets/theme_toggle_button.dart';
import 'faqs_screen.dart';
import 'home_screen.dart';
import 'institutes_screen.dart';
import 'schools_screen.dart';
import 'short_courses_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;
  final GlobalKey<HomeScreenState> _homeKey = GlobalKey<HomeScreenState>();

  void _switchTab(int index) {
    if (index < 0 || index > 4) return;
    setState(() => _selectedIndex = index);
  }

  Widget _withFabSpace(Widget child) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 76),
      child: child,
    );
  }

  PreferredSizeWidget _buildHeader(bool isDark) {
    return AppBar(
      backgroundColor: isDark ? AppTheme.darkBackground : AppTheme.primaryGreen,
      foregroundColor: Colors.white,
      elevation: 0,
      scrolledUnderElevation: 0,
      automaticallyImplyLeading: false,
      titleSpacing: 16,
      title: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: AppTheme.accentGold,
                width: 1.4,
              ),
            ),
            child: Image.asset(
              'assets/images/logo.png',
              height: 24,
              fit: BoxFit.contain,
              errorBuilder: (_, __, ___) => const Icon(
                Icons.school_rounded,
                size: 22,
                color: AppTheme.primaryGreen,
              ),
            ),
          ),
          const SizedBox(width: 10),
          const Text(
            'DeKUT Marketing',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.2,
              color: Colors.white,
            ),
          ),
        ],
      ),
      actions: [
        ThemeToggleButton(
          iconColor: isDark ? AppTheme.accentGold : Colors.white,
        ),
        const SizedBox(width: 6),
        const Padding(
          padding: EdgeInsets.only(right: 14),
          child: ProfileAvatarButton(),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final pages = [
      HomeScreen(key: _homeKey, onNavigate: _switchTab),
      _withFabSpace(const SchoolsScreen()),
      _withFabSpace(const InstitutesScreen()),
      _withFabSpace(const ShortCoursesScreen()),
      _withFabSpace(
        FAQsScreen(
          onSendInquiry: () => _homeKey.currentState?.openInquiryDialog(),
        ),
      ),
    ];

    return Scaffold(
      appBar: _buildHeader(isDark),
      body: IndexedStack(
        index: _selectedIndex,
        children: pages,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: _switchTab,
        backgroundColor: isDark ? AppTheme.darkSurface : Colors.white,
        indicatorColor: isDark
            ? AppTheme.emeraldAccent.withValues(alpha: 0.22)
            : AppTheme.primaryGreen.withValues(alpha: 0.14),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.school_outlined),
            selectedIcon: Icon(Icons.school_rounded),
            label: 'Schools',
          ),
          NavigationDestination(
            icon: Icon(Icons.account_balance_outlined),
            selectedIcon: Icon(Icons.account_balance_rounded),
            label: 'Institutes',
          ),
          NavigationDestination(
            icon: Icon(Icons.workspace_premium_outlined),
            selectedIcon: Icon(Icons.workspace_premium_rounded),
            label: 'Short Courses',
          ),
          NavigationDestination(
            icon: Icon(Icons.help_outline_rounded),
            selectedIcon: Icon(Icons.help_rounded),
            label: 'FAQs',
          ),
        ],
      ),
    );
  }
}