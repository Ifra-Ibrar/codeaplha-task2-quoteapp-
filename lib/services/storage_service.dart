/* lib/services/storage_service.dart
import 'package:shared_preferences/shared_preferences.dart';
import '../models/quote.dart';

class StorageService {
  static const String _favKey = 'favorite_quotes_v1';

  // Save single favorite
  static Future<void> saveFavorite(Quote quote) async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(_favKey) ?? <String>[];
    // avoid duplicates by id
    if (!list.any((e) => Quote.fromJson(e).id == quote.id)) {
      list.add(quote.toJson());
      await prefs.setStringList(_favKey, list);
    }
  }

  // Remove by id
  static Future<void> removeFavorite(String id) async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(_favKey) ?? <String>[];
    list.removeWhere((e) => Quote.fromJson(e).id == id);
    await prefs.setStringList(_favKey, list);
  }

  // Get all favorites
  static Future<List<Quote>> getFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(_favKey) ?? <String>[];
    return list.map((e) => Quote.fromJson(e)).toList();
  }

  // Check if favorite
  static Future<bool> isFavorite(String id) async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(_favKey) ?? <String>[];
    return list.any((e) => Quote.fromJson(e).id == id);
  }

  // Clear all
  static Future<void> clearFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_favKey);
  }
}
*/
import 'package:shared_preferences/shared_preferences.dart';
import '../models/quote.dart';
import 'dart:convert';

class StorageService {
  static const _favoritesKey = "favorite_quotes";

  // Load Favorite Quotes List
  static Future<List<Quote>> loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final stored = prefs.getStringList(_favoritesKey) ?? [];
    return stored.map((e) => Quote.fromJson(json.decode(e))).toList();
  }

  // Save Favorite Quotes List
  static Future<void> _saveFavorites(List<Quote> quotes) async {
    final prefs = await SharedPreferences.getInstance();
    final data = quotes.map((q) => json.encode(q.toJson())).toList();
    await prefs.setStringList(_favoritesKey, data);
  }

  // Check if Quote is Favorite
  static Future<bool> isFavorite(String text) async {
    final favorites = await loadFavorites();
    return favorites.any((q) => q.text == text);
  }

  // ✅ Toggle Favorite Function (Add / Remove)
  static Future<void> toggleFavorite(Quote quote) async {
    final favorites = await loadFavorites();
    final index = favorites.indexWhere((q) => q.text == quote.text);

    if (index >= 0) {
      favorites.removeAt(index);
    } else {
      favorites.add(quote);
    }

    await _saveFavorites(favorites);
  }
}
