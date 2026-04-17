import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:proj_w_rana/models/resulets/resulets_modle.dart';

class FavoritesService {
  static const String _favoritesKey = 'favorite_articles';

  // Save a favorite article
  Future<void> addFavorite(ResuletsModle article) async {
    final prefs = await SharedPreferences.getInstance();
    final favorites = await getFavorites();

    // Check if article is already in favorites (by ID)
    if (!favorites.any((fav) => fav.id == article.id)) {
      favorites.add(article);
      await _saveFavorites(prefs, favorites);
    }
  }

  // Remove a favorite article
  Future<void> removeFavorite(int articleId) async {
    final prefs = await SharedPreferences.getInstance();
    final favorites = await getFavorites();

    favorites.removeWhere((article) => article.id == articleId);
    await _saveFavorites(prefs, favorites);
  }

  // Check if an article is favorited
  Future<bool> isFavorite(int articleId) async {
    final favorites = await getFavorites();
    return favorites.any((article) => article.id == articleId);
  }

  // Get all favorite articles
  Future<List<ResuletsModle>> getFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final favoritesJson = prefs.getStringList(_favoritesKey) ?? [];

    return favoritesJson
        .map((jsonStr) {
          try {
            final Map<String, dynamic> json = jsonDecode(jsonStr);
            return ResuletsModleMapper.fromMap(json);
          } catch (e) {
            return null;
          }
        })
        .whereType<ResuletsModle>()
        .toList();
  }

  // Save favorites list to SharedPreferences
  Future<void> _saveFavorites(
    SharedPreferences prefs,
    List<ResuletsModle> favorites,
  ) async {
    final favoritesJson = favorites
        .map((article) => jsonEncode(article.toMap()))
        .toList();
    await prefs.setStringList(_favoritesKey, favoritesJson);
  }

  // Toggle favorite status
  Future<bool> toggleFavorite(ResuletsModle article) async {
    final isFav = await isFavorite(article.id);
    if (isFav) {
      await removeFavorite(article.id);
      return false;
    } else {
      await addFavorite(article);
      return true;
    }
  }
}
