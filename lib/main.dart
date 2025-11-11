/*
// lib/main.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'screens/home_page.dart';
import 'screens/quote_page.dart';
import 'screens/favorites_page.dart';

void main() {
  runApp(const NeonQuotesApp());
}

class NeonQuotesApp extends StatelessWidget {
  const NeonQuotesApp({super.key});

  @override
  Widget build(BuildContext context) {
    const neon = Color(0xFF00F5A0);

    final base = ThemeData.dark(useMaterial3: true);
    final theme = base.copyWith(
      scaffoldBackgroundColor: const Color(0xFF06070B),
      colorScheme: base.colorScheme.copyWith(primary: neon, secondary: neon),
      textTheme: GoogleFonts.montserratTextTheme(
        base.textTheme,
      ).apply(bodyColor: Colors.white),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w600,
        ),
      ),
    );

    return MaterialApp(
      title: 'Neon Quotes',
      debugShowCheckedModeBanner: false,
      theme: theme,
      routes: {
        '/': (_) => const HomePage(),
        '/quotes': (_) => const QuotesPage(),
        '/favorites': (_) => const FavoritesPage(),
      },
    );
  }
}
*/
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'screens/home_page.dart';
import 'screens/quote_page.dart';
import 'screens/favorites_page.dart';
import 'screens/splash.dart'; // Import SplashScreen

void main() {
  runApp(const NeonQuotesApp());
}

class NeonQuotesApp extends StatelessWidget {
  const NeonQuotesApp({super.key});

  @override
  Widget build(BuildContext context) {
    const neon = Color(0xFF00F5A0);

    final base = ThemeData.dark(useMaterial3: true);
    final theme = base.copyWith(
      scaffoldBackgroundColor: const Color(0xFF06070B),
      colorScheme: base.colorScheme.copyWith(primary: neon, secondary: neon),
      textTheme: GoogleFonts.montserratTextTheme(
        base.textTheme,
      ).apply(bodyColor: Colors.white),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w600,
        ),
      ),
    );

    return MaterialApp(
      title: 'Neon Quotes',
      debugShowCheckedModeBanner: false,
      theme: theme,
      initialRoute: '/splash', // Start with splash
      routes: {
        '/splash': (_) => const SplashScreen(),
        '/home': (_) => const HomePage(),
        '/quotes': (_) => const QuotesPage(),
        '/favorites': (_) => const FavoritesPage(),
      },
    );
  }
}
