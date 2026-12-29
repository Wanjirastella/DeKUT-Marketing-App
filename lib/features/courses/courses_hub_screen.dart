import 'package:flutter/material.dart';
import '../../screens/institutes_screen.dart';
import '../../screens/schools_screen.dart';
import '../../screens/short_courses_screen.dart';
import '../../theme/app_theme.dart';

class CoursesHubScreen extends StatelessWidget {
  const CoursesHubScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final barColor = isDark ? AppTheme.darkSurface : AppTheme.primaryGreen;

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor:
            isDark ? AppTheme.darkBackground : const Color(0xFFF4F7F5),
        body: Column(
          children: [
            Material(
              color: barColor,
              elevation: 2,
              child: const TabBar(
                indicatorColor: AppTheme.accentGold,
                indicatorWeight: 3,
                indicatorSize: TabBarIndicatorSize.tab,
                labelColor: Colors.white,
                unselectedLabelColor: Colors.white70,
                labelStyle: TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.2,
                ),
                unselectedLabelStyle: TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w600,
                ),
                tabs: [
                  Tab(
                    icon: Icon(Icons.school_outlined, size: 18),
                    text: 'Schools',
                  ),
                  Tab(
                    icon: Icon(Icons.account_balance_outlined, size: 18),
                    text: 'Institutes',
                  ),
                  Tab(
                    icon: Icon(Icons.workspace_premium_outlined, size: 18),
                    text: 'Short Courses',
                  ),
                ],
              ),
            ),
            const Expanded(
              child: TabBarView(
                children: [
                  SchoolsScreen(showAppBar: false),
                  InstitutesScreen(),
                  ShortCoursesScreen(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}