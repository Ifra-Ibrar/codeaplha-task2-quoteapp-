import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../services/storage_service.dart';
import '../models/quote.dart';

class FavoritesPage extends StatefulWidget {
  const FavoritesPage({super.key});

  @override
  State<FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends State<FavoritesPage> {
  List<Quote> favorites = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadFavorites();
  }

  Future<void> loadFavorites() async {
    final data = await StorageService.loadFavorites();
    setState(() {
      favorites = data;
      isLoading = false;
    });
  }

  Future<void> removeFavorite(Quote quote) async {
    await StorageService.toggleFavorite(quote);
    await loadFavorites();
  }

  @override
  Widget build(BuildContext context) {
    const neon = Color(0xFF00F5A0);

    return Scaffold(
      backgroundColor: const Color(0xFF05060A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF05060A),
        elevation: 0,
        centerTitle: true,
        title: Text(
          "Favorites",
          style: GoogleFonts.montserrat(
            color: neon,
            fontWeight: FontWeight.w600,
            fontSize: 20,
          ),
        ),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator(color: neon))
          : favorites.isEmpty
          ? Center(
              child: Text(
                "No favorites yet ♥",
                style: GoogleFonts.montserrat(
                  color: Colors.white54,
                  fontSize: 18,
                ),
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.all(18),
              itemCount: favorites.length,
              separatorBuilder: (_, __) => const SizedBox(height: 14),
              itemBuilder: (context, index) {
                final quote = favorites[index];
                return Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: neon.withOpacity(0.4), width: 1),
                    boxShadow: [
                      BoxShadow(
                        color: neon.withOpacity(0.25),
                        blurRadius: 20,
                        spreadRadius: 1,
                      ),
                    ],
                    gradient: const LinearGradient(
                      colors: [Color(0xFF06070B), Color(0xFF0D1016)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '"${quote.text}"',
                        style: GoogleFonts.montserrat(
                          color: Colors.white,
                          fontSize: 17,
                          height: 1.4,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        "- ${quote.author}",
                        style: GoogleFonts.montserrat(
                          color: Colors.white70,
                          fontSize: 14,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Align(
                        alignment: Alignment.centerRight,
                        child: IconButton(
                          icon: const Icon(Icons.delete, color: neon, size: 24),
                          onPressed: () => removeFavorite(quote),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}
