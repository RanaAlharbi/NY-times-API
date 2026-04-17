import 'package:flutter/material.dart';
import 'package:proj_w_rana/models/resulets/resulets_modle.dart';
import 'package:proj_w_rana/services/favorites_service.dart';

class ArticleDetailController extends ChangeNotifier {
  final FavoritesService _favoritesService = FavoritesService();
  final ResuletsModle article;

  bool _isFavorite = false;
  bool _isLoading = true;

  bool get isFavorite => _isFavorite;
  bool get isLoading => _isLoading;

  ArticleDetailController({required this.article}) {
    _checkFavoriteStatus();
  }

  Future<void> _checkFavoriteStatus() async {
    _isFavorite = await _favoritesService.isFavorite(article.id);
    _isLoading = false;
    notifyListeners();
  }

  Future<bool> toggleFavorite() async {
    final newStatus = await _favoritesService.toggleFavorite(article);
    _isFavorite = newStatus;
    notifyListeners();
    return newStatus;
  }
}
