import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'constants/app_constants.dart';
import 'firebase_options.dart';
import 'screens/main_screen.dart';
import 'screens/welcome_screen.dart';
import 'theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    await dotenv.load(fileName: '.env');
  } catch (e) {
    debugPrint('Warning: Could not load .env file: $e');
  }

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  final prefs = await SharedPreferences.getInstance();
  final savedTheme = prefs.getString('themeMode');
  DeKUTMarketingApp.themeNotifier.value =
      savedTheme == 'dark' ? ThemeMode.dark : ThemeMode.light;

  runApp(const DeKUTMarketingApp());
}

class DeKUTMarketingApp extends StatefulWidget {
  const DeKUTMarketingApp({super.key});

  static final ValueNotifier<ThemeMode> themeNotifier =
      ValueNotifier(ThemeMode.light);

  static final ValueNotifier<bool> showWelcomeScreen =
      ValueNotifier(true);

  static Future<void> toggleTheme() async {
    final newMode = themeNotifier.value == ThemeMode.light
        ? ThemeMode.dark
        : ThemeMode.light;

    themeNotifier.value = newMode;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      'themeMode',
      newMode == ThemeMode.dark ? 'dark' : 'light',
    );
  }

  static void openWelcome() {
    showWelcomeScreen.value = true;
  }

  static void enterAppAsGuest() {
    showWelcomeScreen.value = false;
  }

  @override
  State<DeKUTMarketingApp> createState() => _DeKUTMarketingAppState();
}

class _DeKUTMarketingAppState extends State<DeKUTMarketingApp> {
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: DeKUTMarketingApp.themeNotifier,
      builder: (context, currentMode, child) {
        return MaterialApp(
          title: AppConstants.appName,
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: currentMode,
          home: const AuthGate(),
        );
      },
    );
  }
}

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }

        return ValueListenableBuilder<bool>(
          valueListenable: DeKUTMarketingApp.showWelcomeScreen,
          builder: (context, forceWelcome, _) {
            if (forceWelcome) {
              return const WelcomeScreen();
            }
            return const MainScreen();
          },
        );
      },
    );
  }
}