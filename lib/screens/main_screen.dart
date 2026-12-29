import 'package:flutter/material.dart';
import '../features/courses/courses_hub_screen.dart';
import '../features/enterprises/services_hub_screen.dart';
import '../theme/app_theme.dart';
import '../widgets/profile_sheet.dart';
import '../widgets/theme_toggle_button.dart';
import 'ai_home_screen.dart';
import 'faqs_screen.dart';
import 'home_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;
  final GlobalKey<HomeScreenState> _homeKey = GlobalKey<HomeScreenState>();

  void _switchTab(int index) {
    if (index < 0 || index > 3) return;
    setState(() => _selectedIndex = index);
  }

  void _openAiAssistant() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => const AiHomeScreen(),
      ),
    );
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
      _withFabSpace(HomeScreen(key: _homeKey, onNavigate: _switchTab)),
      _withFabSpace(const CoursesHubScreen()),
      _withFabSpace(const ServicesHubScreen()),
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
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      floatingActionButton: _FloatingAiCard(
        isDark: isDark,
        onTap: _openAiAssistant,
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
            label: 'Courses',
          ),
          NavigationDestination(
            icon: Icon(Icons.storefront_outlined),
            selectedIcon: Icon(Icons.storefront_rounded),
            label: 'Services',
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

class _FloatingAiCard extends StatelessWidget {
  const _FloatingAiCard({
    required this.isDark,
    required this.onTap,
  });

  final bool isDark;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final cardBg = isDark ? AppTheme.darkElevated : Colors.white;
    final borderColor = isDark ? AppTheme.accentGold : AppTheme.primaryGreen;
    final textColor = isDark ? Colors.white : AppTheme.deepForestGreen;

    return Material(
      color: cardBg,
      elevation: 6,
      shadowColor: Colors.black.withValues(alpha: 0.22),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(color: borderColor, width: 1.5),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(7),
                decoration: BoxDecoration(
                  color: isDark
                      ? AppTheme.emeraldAccent.withValues(alpha: 0.18)
                      : AppTheme.primaryGreen.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  Icons.smart_toy_rounded,
                  size: 20,
                  color: isDark ? AppTheme.emeraldAccent : AppTheme.primaryGreen,
                ),
              ),
              const SizedBox(width: 10),
              Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Ask DeKUT AI',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                      color: textColor,
                    ),
                  ),
                  Text(
                    'Courses & admissions',
                    style: TextStyle(
                      fontSize: 10.5,
                      color: isDark ? Colors.white70 : Colors.grey.shade600,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}