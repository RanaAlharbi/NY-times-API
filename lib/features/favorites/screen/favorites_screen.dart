import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';
import 'package:flutter/material.dart';
import 'package:proj_w_rana/features/article_details/screen/article_detail_screen.dart';
import 'package:proj_w_rana/features/favorites/controller/favorites_controller.dart';
import 'package:proj_w_rana/features/favorites/widget/empty_favorites_widget.dart';
import 'package:proj_w_rana/features/favorites/widget/favorite_article_card.dart';
import 'package:proj_w_rana/features/favorites/widget/search_widget.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  late FavoritesController _controller;

  @override
  void initState() {
    super.initState();
    _controller = FavoritesController();
    _controller.addListener(_onControllerUpdate);
    _controller.loadFavorites();
  }

  @override
  void dispose() {
    _controller.removeListener(_onControllerUpdate);
    _controller.dispose();
    super.dispose();
  }

  void _onControllerUpdate() {
    setState(() {});
  }

  Future<void> _handleRemoveFavorite(int articleId) async {
    await _controller.removeFavorite(articleId);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        content: AwesomeSnackbarContent(
          title: "(◡︵◡)",
          message: 'Removed from favorites',
          contentType: ContentType.help,
        ),
        duration: Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Favorite Articles'), centerTitle: true),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 10),
            SearchWidget(controller: _controller),
            const SizedBox(height: 10),
            Expanded(
              child: _controller.isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : _controller.favorites.isEmpty
                  ? const EmptyFavoritesWidget()
                  : _controller.filteredFavorites.isEmpty
                  ? const Center(child: Text('No matching favorites found.'))
                  : RefreshIndicator(
                      color: Color(0xFF8EC3B0),
                      onRefresh: _controller.loadFavorites,
                      child: ListView.builder(
                        padding: const EdgeInsets.all(16),
                        itemCount: _controller.filteredFavorites.length,
                        itemBuilder: (context, index) {
                          final article = _controller.filteredFavorites[index];
                          return FavoriteArticleCard(
                            article: article,
                            onTap: () async {
                              await Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      ArticleDetailScreen(article: article),
                                ),
                              );
                              _controller.loadFavorites();
                            },
                            onRemove: () => _handleRemoveFavorite(article.id),
                          );
                        },
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
