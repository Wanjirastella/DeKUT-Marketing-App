import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter/material.dart';

import '../constants/app_constants.dart';
import '../widgets/profile_sheet.dart';
import 'ai_home_screen.dart';
import 'chat_test_screen.dart';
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

  static const Color primaryGreen = Color(0xFF006837);
  static const Color darkGreen = Color(0xFF003D25);
  static const Color accentGold = Color(0xFFFFB800);

  void _switchTab(int index) {
    if (_selectedIndex == index) return;
    setState(() => _selectedIndex = index);
  }

  void _openAIChatbot() {
    Navigator.push(
      context,
      MaterialPageRoute<void>(builder: (_) => const AiHomeScreen()),
    );
  }

  void _openChatTestScreen() {
    Navigator.push(
      context,
      MaterialPageRoute<void>(builder: (_) => const ChatTestScreen()),
    );
  }

  /// Gives list tabs extra bottom space so the AI Guide button
  /// never covers the last item.
  Widget _withFabSpace(Widget page) {
    final media = MediaQuery.of(context);
    return MediaQuery(
      data: media.copyWith(
        padding: media.padding.copyWith(bottom: media.padding.bottom + 88),
      ),
      child: page,
    );
  }

  PreferredSizeWidget _buildHeader(bool isDark) {
    return AppBar(
      automaticallyImplyLeading: false,
      toolbarHeight: 68,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
      backgroundColor: Colors.transparent,
      foregroundColor: Colors.white,
      titleSpacing: 16,
      flexibleSpace: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: isDark
                ? const [Color(0xFF09130E), Color(0xFF123022)]
                : const [darkGreen, primaryGreen],
          ),
        ),
      ),
      title: Row(
        children: [
          // Logo tile
          Container(
            width: 42,
            height: 42,
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Image.asset(
              'assets/images/logo.png',
              fit: BoxFit.contain,
              errorBuilder: (_, __, ___) => const Icon(
                Icons.school_rounded,
                color: primaryGreen,
                size: 26,
              ),
            ),
          ),
          const SizedBox(width: 12),
          // Title + tagline
          Flexible(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppConstants.appName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.3,
                  ),
                ),
                const SizedBox(height: 1),
                const Text(
                  AppConstants.tagline,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: Color(0xFFFFC20E),
                    fontSize: 9.5,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.6,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      actions: [
        // Debug-only testing button (hidden in release builds).
        if (kDebugMode)
          IconButton(
            tooltip: 'Test Chat Database',
            onPressed: _openChatTestScreen,
            icon: const Icon(Icons.cloud_upload_rounded),
          ),
        const Padding(
          padding: EdgeInsets.only(right: 16, left: 4),
          child: ProfileAvatarButton(),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final pages = <Widget>[
      HomeScreen(onNavigate: _switchTab),
      _withFabSpace(const SchoolsScreen()),
      _withFabSpace(const InstitutesScreen()),
      _withFabSpace(const ShortCoursesScreen()),
      _withFabSpace(const FAQsScreen()),
    ];

    return Scaffold(
      appBar: _buildHeader(isDark),

      // Preserves each tab's state when switching.
      body: IndexedStack(index: _selectedIndex, children: pages),

      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: _switchTab,
        backgroundColor: Theme.of(context).colorScheme.surface,
        indicatorColor: primaryGreen.withValues(alpha: 0.13),
        elevation: 3,
        height: 68,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded, color: primaryGreen),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.school_outlined),
            selectedIcon: Icon(Icons.school_rounded, color: primaryGreen),
            label: 'Schools',
          ),
          NavigationDestination(
            icon: Icon(Icons.account_balance_outlined),
            selectedIcon:
                Icon(Icons.account_balance_rounded, color: primaryGreen),
            label: 'Institutes',
          ),
          NavigationDestination(
            icon: Icon(Icons.workspace_premium_outlined),
            selectedIcon:
                Icon(Icons.workspace_premium_rounded, color: primaryGreen),
            label: 'Short Courses',
          ),
          NavigationDestination(
            icon: Icon(Icons.help_outline_rounded),
            selectedIcon: Icon(Icons.help_rounded, color: primaryGreen),
            label: 'FAQs',
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton.extended(
        heroTag: 'discoverDekutAiGuide',
        onPressed: _openAIChatbot,
        backgroundColor: accentGold,
        foregroundColor: darkGreen,
        elevation: 4,
        icon: const Icon(Icons.smart_toy_rounded),
        label: const Text(
          'AI Guide',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}