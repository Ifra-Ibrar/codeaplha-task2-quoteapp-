/*
// lib/screens/home_page.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/neon_button.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static Route route() {
    return PageRouteBuilder(
      pageBuilder: (_, __, ___) => const HomePage(),
      transitionsBuilder: (_, animation, __, child) {
        return FadeTransition(opacity: animation, child: child);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    const neon = Color(0xFF00F5A0);

    return Scaffold(
      backgroundColor: const Color(0xFF05060A),
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // 🔹 App Title Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Neon Quotes',
                      style: GoogleFonts.montserrat(
                        color: neon,
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 60),

                // 🔹 Glass Effect Card
                Container(
                  padding: const EdgeInsets.all(32),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: neon.withOpacity(0.4), width: 1),
                    boxShadow: [
                      BoxShadow(
                        color: neon.withOpacity(0.3),
                        blurRadius: 35,
                        spreadRadius: 2,
                      ),
                    ],
                    gradient: const LinearGradient(
                      colors: [Color(0xFF0A0D14), Color(0xFF11151E)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  child: Column(
                    children: [
                      Icon(Icons.format_quote_rounded, size: 110, color: neon),
                      const SizedBox(height: 20),
                      Text(
                        "Discover Thoughts",
                        style: GoogleFonts.montserrat(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        "Unlock daily motivation & save your favorite quotes with style.",
                        textAlign: TextAlign.center,
                        style: GoogleFonts.montserrat(
                          color: Colors.white70,
                          fontSize: 14,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 45),

                // 🔹 Start Button
                NeonButton(
                  onPressed: () => Navigator.pushNamed(context, '/quotes'),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.auto_awesome, color: neon),
                      const SizedBox(width: 10),
                      Text(
                        'Start Exploring',
                        style: GoogleFonts.montserrat(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                // 🔹 Favorites Shortcut
                TextButton(
                  onPressed: () => Navigator.pushNamed(context, '/favorites'),
                  child: Text(
                    "View Favorite Quotes ♥",
                    style: GoogleFonts.montserrat(
                      color: neon.withOpacity(0.9),
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),

                const Spacer(),

                // Footer
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Text(
                    "Made with ❤ Modern Neon UI",
                    style: GoogleFonts.montserrat(
                      color: Colors.white38,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
*/
// lib/screens/home_page.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/neon_button.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static Route route() {
    return PageRouteBuilder(
      pageBuilder: (_, __, ___) => const HomePage(),
      transitionsBuilder: (_, animation, __, child) {
        return FadeTransition(opacity: animation, child: child);
      },
    );
  }

  final Color neon = const Color(0xFF00F5A0);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF05060A),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // 🔹 App Title
                Text(
                  'Neon Quotes',
                  style: GoogleFonts.montserrat(
                    color: neon,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 60),

                // 🔹 Glass Card
                _buildGlassCard(),

                const SizedBox(height: 45),

                // 🔹 Start Button
                NeonButton(
                  onPressed: () => Navigator.pushNamed(context, '/quotes'),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.auto_awesome, color: neon),
                      const SizedBox(width: 10),
                      Text(
                        'Start Exploring',
                        style: GoogleFonts.montserrat(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // 🔹 Favorites Shortcut
                TextButton(
                  onPressed: () => Navigator.pushNamed(context, '/favorites'),
                  child: Text(
                    "View Favorite Quotes ♥",
                    style: GoogleFonts.montserrat(
                      color: neon.withOpacity(0.9),
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),

                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildGlassCard() {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: neon.withOpacity(0.4), width: 1),
        boxShadow: [
          BoxShadow(
            color: neon.withOpacity(0.3),
            blurRadius: 35,
            spreadRadius: 2,
          ),
        ],
        gradient: const LinearGradient(
          colors: [Color(0xFF0A0D14), Color(0xFF11151E)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        children: [
          Icon(Icons.format_quote_rounded, size: 110, color: neon),
          const SizedBox(height: 20),
          Text(
            "Discover Thoughts",
            style: GoogleFonts.montserrat(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            "Unlock daily motivation & save your favorite quotes with style.",
            textAlign: TextAlign.center,
            style: GoogleFonts.montserrat(
              color: Colors.white70,
              fontSize: 14,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}
