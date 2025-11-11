/* lib/screens/quote_page.dart
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';
import '../models/quote.dart';
import '../data/quote_data.dart';
import '../services/storage_service.dart';
import '../widgets/neon_button.dart';

class QuotePage extends StatefulWidget {
  const QuotePage({super.key});

  @override
  State<QuotePage> createState() => _QuotePageState();
}

class _QuotePageState extends State<QuotePage> {
  late List<String> _categories;
  late String _selectedCategory;
  late List<Quote> _list;
  late Quote _current;
  final Random _rnd = Random();
  bool _isFav = false;

  @override
  void initState() {
    super.initState();
    _categories = quotesByCategory.keys.toList();
    _selectedCategory = _categories.first;
    _list = quotesByCategory[_selectedCategory] ?? [];
    _current = _list[_rnd.nextInt(_list.length)];
    _updateFavorite();
  }

  void _switchCategory(String cat) {
    setState(() {
      _selectedCategory = cat;
      _list = quotesByCategory[cat] ?? [];
      _current = _list[_rnd.nextInt(_list.length)];
    });
    _updateFavorite();
  }

  void _nextQuote() {
    setState(() {
      if (_list.isEmpty) return;
      Quote q;
      do {
        q = _list[_rnd.nextInt(_list.length)];
      } while (q.id == _current.id && _list.length > 1);
      _current = q;
    });
    _updateFavorite();
  }

  Future<void> _updateFavorite() async {
    final fav = await StorageService.isFavorite(_current.id);
    if (mounted) setState(() => _isFav = fav);
  }

  Future<void> _toggleFavorite() async {
    if (_isFav) {
      await StorageService.removeFavorite(_current.id);
      if (mounted) setState(() => _isFav = false);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Removed from favorites')));
    } else {
      await StorageService.addFavorite(_current);
      if (mounted) setState(() => _isFav = true);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Saved to favorites')));
    }
  }

  void _copyQuote() {
    Clipboard.setData(
      ClipboardData(text: '"${_current.text}" — ${_current.author}'),
    );
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Copied to clipboard')));
  }

  void _shareQuote() {
    Share.share('"${_current.text}" — ${_current.author}');
  }

  @override
  Widget build(BuildContext context) {
    const neon = Color(0xFF00F5A0);

    return Scaffold(
      backgroundColor: const Color(0xFF06070B),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          'Quote',
          style: GoogleFonts.montserrat(fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
          child: Column(
            children: [
              // category chips
              SizedBox(
                height: 40,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (ctx, i) {
                    final c = _categories[i];
                    final selected = c == _selectedCategory;
                    return GestureDetector(
                      onTap: () => _switchCategory(c),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: selected
                              ? neon.withOpacity(0.12)
                              : Colors.white.withOpacity(0.02),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: neon.withOpacity(selected ? 0.18 : 0.06),
                          ),
                        ),
                        child: Text(
                          c,
                          style: GoogleFonts.montserrat(
                            color: selected ? Colors.white : Colors.white70,
                            fontWeight: selected
                                ? FontWeight.w700
                                : FontWeight.w500,
                          ),
                        ),
                      ),
                    );
                  },
                  separatorBuilder: (_, __) => const SizedBox(width: 10),
                  itemCount: _categories.length,
                ),
              ),

              const SizedBox(height: 18),

              // quote card
              Expanded(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 360),
                  child: Container(
                    key: ValueKey(_current.id),
                    padding: const EdgeInsets.all(22),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.02),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: neon.withOpacity(0.09),
                        width: 1,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: neon.withOpacity(0.06),
                          blurRadius: 42,
                          spreadRadius: 1,
                          offset: const Offset(0, 16),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Flexible(
                          child: SingleChildScrollView(
                            child: Text(
                              '"${_current.text}"',
                              textAlign: TextAlign.center,
                              style: GoogleFonts.montserrat(
                                color: Colors.white,
                                fontSize: 22,
                                fontWeight: FontWeight.w600,
                                height: 1.35,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        Align(
                          alignment: Alignment.centerRight,
                          child: Text(
                            '- ${_current.author}',
                            style: GoogleFonts.montserrat(
                              color: Colors.grey.shade300,
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 18),

              // action row
              Row(
                children: [
                  IconButton(
                    onPressed: _toggleFavorite,
                    icon: Icon(_isFav ? Icons.favorite : Icons.favorite_border),
                    color: _isFav ? Colors.redAccent : neon,
                    tooltip: _isFav ? 'Remove Favorite' : 'Add Favorite',
                  ),
                  IconButton(
                    onPressed: _copyQuote,
                    icon: const Icon(Icons.copy_outlined),
                    color: Colors.white70,
                    tooltip: 'Copy',
                  ),
                  IconButton(
                    onPressed: _shareQuote,
                    icon: const Icon(Icons.share_outlined),
                    color: neon,
                    tooltip: 'Share',
                  ),
                  const Spacer(),
                  SizedBox(
                    width: 140,
                    child: NeonButton(
                      onPressed: _nextQuote,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.refresh, color: neon),
                          const SizedBox(width: 8),
                          Text(
                            'New',
                            style: GoogleFonts.montserrat(color: Colors.white),
                          ),
                        ],
                      ),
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
*/
// lib/screens/quote_page.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:share_plus/share_plus.dart';
import 'package:flutter/services.dart';
import '../models/quote.dart';
import '../services/quote_service.dart';
import '../services/storage_service.dart';

class QuotesPage extends StatefulWidget {
  const QuotesPage({super.key});

  @override
  State<QuotesPage> createState() => _QuotesPageState();
}

class _QuotesPageState extends State<QuotesPage> {
  Quote? currentQuote;
  bool isFavorite = false;

  Future<void> loadQuote() async {
    try {
      final fetched = await QuoteService.fetchQuote();
      final q = Quote(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        text: fetched['quote']!,
        author: fetched['author']!,
      );

      final fav = await StorageService.isFavorite(q.text);

      setState(() {
        currentQuote = q;
        isFavorite = fav;
      });
    } catch (_) {
      setState(() {
        currentQuote = Quote(
          id: 'err',
          text: 'Unable to load quote. Check your internet.',
          author: '',
        );
      });
    }
  }

  @override
  void initState() {
    super.initState();
    loadQuote();
  }

  Future<void> toggleFavorite() async {
    if (currentQuote == null) return;
    await StorageService.toggleFavorite(currentQuote!);
    final fav = await StorageService.isFavorite(currentQuote!.text);
    setState(() => isFavorite = fav);
  }

  void copyQuote() {
    if (currentQuote == null) return;
    Clipboard.setData(
      ClipboardData(text: '"${currentQuote!.text}" — ${currentQuote!.author}'),
    );
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("Copied to clipboard")));
  }

  void shareQuote() {
    if (currentQuote == null) return;
    Share.share('"${currentQuote!.text}"\n— ${currentQuote!.author}');
  }

  @override
  Widget build(BuildContext context) {
    const neon = Color(0xFF00F5A0);

    return Scaffold(
      backgroundColor: const Color(0xFF05060A),
      body: SafeArea(
        child: currentQuote == null
            ? const Center(child: CircularProgressIndicator())
            : Padding(
                padding: const EdgeInsets.all(22),
                child: Column(
                  children: [
                    // Header Row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const SizedBox(width: 40),
                        Text(
                          'Daily Inspiration',
                          style: GoogleFonts.montserrat(
                            color: neon,
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        IconButton(
                          onPressed: toggleFavorite,
                          icon: Icon(
                            isFavorite ? Icons.favorite : Icons.favorite_border,
                            color: neon,
                            size: 26,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 40),

                    // Quote Card
                    Expanded(
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 400),
                        child: Container(
                          key: ValueKey(currentQuote!.text),
                          padding: const EdgeInsets.all(24),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(
                              color: neon.withOpacity(0.4),
                              width: 1,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: neon.withOpacity(0.25),
                                blurRadius: 18,
                                spreadRadius: 2,
                              ),
                            ],
                            gradient: const LinearGradient(
                              colors: [Color(0xFF06070B), Color(0xFF0D1016)],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                '"${currentQuote!.text}"',
                                textAlign: TextAlign.center,
                                style: GoogleFonts.montserrat(
                                  color: Colors.white,
                                  fontSize: 20,
                                  height: 1.4,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              const SizedBox(height: 16),
                              Text(
                                '- ${currentQuote!.author}',
                                style: GoogleFonts.montserrat(
                                  color: Colors.white70,
                                  fontSize: 15,
                                  fontStyle: FontStyle.italic,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 30),

                    // Action Buttons
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        IconButton(
                          onPressed: copyQuote,
                          icon: const Icon(Icons.copy, color: neon, size: 28),
                        ),
                        const SizedBox(width: 25),
                        IconButton(
                          onPressed: shareQuote,
                          icon: const Icon(Icons.share, color: neon, size: 28),
                        ),
                      ],
                    ),

                    const SizedBox(height: 12),

                    // Next Quote Button
                    ElevatedButton(
                      onPressed: loadQuote,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: neon,
                        foregroundColor: Colors.black,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 45,
                          vertical: 14,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: Text(
                        "New Quote",
                        style: GoogleFonts.montserrat(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ),

                    const SizedBox(height: 10),
                  ],
                ),
              ),
      ),
    );
  }
}
