import 'package:flutter/material.dart';
import 'package:proj_w_rana/models/resulets/resulets_modle.dart';
import 'package:proj_w_rana/services/favorites_service.dart';

// When we call notifyListeners(), all widgets listening to this controller will rebuild
class FavoritesController extends ChangeNotifier {
  final FavoritesService _favoritesService = FavoritesService();


  List<ResuletsModle> _favorites = [];
  bool _isLoading = true;
  String _searchWord = '';


  // When widget reads these values, they get the current state
  List<ResuletsModle> get favorites => _favorites;
  bool get isLoading => _isLoading;
  String get searchWord => _searchWord;

  // automatic filters favorites based on search
  List<ResuletsModle> get filteredFavorites => _favorites
      .where(
        (article) => article.title.toLowerCase().contains(_searchWord),
      )
      .toList();

  // Load favorites from storage
  Future<void> loadFavorites() async {
    // Step 1: Update loading state to true
    _isLoading = true;
    // Step 2: Notify listeners so UI can show loading indicator
    // This tells FavoritesScreen to rebuild and show CircularProgressIndicator
    notifyListeners();

    // Step 3: Fetch favorites from service (async operation)
    _favorites = await _favoritesService.getFavorites();

    // Step 4: Update loading state to false
    _isLoading = false;
    // Step 5: Notify listeners again so UI can show the loaded favorites
    // This tells FavoritesScreen to rebuild and display the favorites list
    notifyListeners();
  }

  // Remove a favorite article
  Future<void> removeFavorite(int articleId) async {
    await _favoritesService.removeFavorite(articleId);
    // Reload favorites to get updated list and notify listeners
    await loadFavorites();
  }

  // Update search filter
  void updateSearchWord(String value) {
    // Update the search word state
    _searchWord = value.toLowerCase();
    // Notify listeners so filteredFavorites is recalculated
    // This makes the ListView rebuild with filtered results
    notifyListeners();
  }
}
