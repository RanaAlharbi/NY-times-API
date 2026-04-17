import 'package:flutter/material.dart';
import 'package:proj_w_rana/features/favorites/controller/favorites_controller.dart';

class SearchWidget extends StatelessWidget {
  const SearchWidget({
    super.key,
    required FavoritesController controller,
  }) : _controller = controller;

  final FavoritesController _controller;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: TextField(
        decoration: InputDecoration(
          hintText: 'Search favorites...',
          prefixIcon: const Icon(Icons.search),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        onChanged: _controller.updateSearchWord,
      ),
    );
  }
}
