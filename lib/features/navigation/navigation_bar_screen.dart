import 'package:flutter/material.dart';
import 'package:proj_w_rana/features/favorites/screen/favorites_screen.dart';
import 'package:proj_w_rana/features/home/screen/home_screen.dart';
import 'package:proj_w_rana/features/topics/screen/topics_screen.dart';

class NavigationBarScreen extends StatefulWidget {
  const NavigationBarScreen({super.key});

  @override
  State<NavigationBarScreen> createState() => _NavigationBarScreenState();
}

class _NavigationBarScreenState extends State<NavigationBarScreen> {
  int _selectedIndex = 0;

  // Initialize screens - no need for async loading
  late final List<Widget> _screens = [
    const HomeScreen(),
    const FavoritesScreen(),
    const TopicsScreen(),
  ];

  /// Handle navigation bar item tap
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: const Color(0xFF6FA894),
        selectedFontSize: 13,
        selectedIconTheme: const IconThemeData(size: 30),
        unselectedItemColor: Colors.black45,

        items: <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(_selectedIndex == 0 ? Icons.home : Icons.home_outlined),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              _selectedIndex == 1 ? Icons.favorite : Icons.favorite_border,
            ),
            label: 'Favorites',
          ),
          BottomNavigationBarItem(
            icon: Icon(_selectedIndex == 2 ? Icons.tag : Icons.tag_outlined),
            label: 'Topics',
          ),
        ],
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
      ),
    );
  }
}
