import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'theme/app_theme.dart';
import 'providers/auth_provider.dart';
import 'providers/articles_provider.dart';
import 'providers/paywall_provider.dart';
import 'providers/preferences_provider.dart';
import 'screens/splash_screen.dart';
import 'screens/onboarding/welcome_screen.dart';
import 'screens/onboarding/register_screen.dart';
import 'screens/onboarding/interests_screen.dart';
import 'screens/home/home_screen.dart';
import 'screens/article_detail_screen.dart';
import 'screens/paywall/paywall_modal.dart';

class PrensaLibreApp extends StatelessWidget {
  const PrensaLibreApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => ArticlesProvider()),
        ChangeNotifierProvider(create: (_) => PaywallProvider()),
        ChangeNotifierProvider(create: (_) => PreferencesProvider()),
      ],
      child: MaterialApp(
        title: 'Prensa Libre',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        initialRoute: '/splash',
        routes: {
          '/splash': (context) => const SplashScreen(),
          '/welcome': (context) => const WelcomeScreen(),
          '/register': (context) => const RegisterScreen(),
          '/interests': (context) => const InterestsScreen(),
          '/home': (context) => const HomeScreen(),
          '/article': (context) => const ArticleDetailScreen(),
          '/paywall': (context) => const PaywallModal(),
        },
      ),
    );
  }
}
