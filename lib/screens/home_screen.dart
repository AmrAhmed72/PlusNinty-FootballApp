import 'package:flutter/material.dart';
import 'package:football/config/palette.dart';
import 'package:football/screens/screen.dart';
import 'package:football/screens/live/live_matches_screen.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:theme_mode_handler/theme_mode_handler.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _bottomNavItem = {
    "Home": Icons.home_outlined,
    "News": Icons.chat_bubble_outline,
    "Matches": Icons.sports_soccer,
    "My Teams": Icons.star_outline
  };

  int _currentIndex = 0;
  
  // Cache for built screens
  final Map<int, Widget> _screenCache = {};

  Widget _getScreen(int index) {
    // Return cached screen if exists, otherwise build and cache it
    if (!_screenCache.containsKey(index)) {
      switch (index) {
        case 0:
          _screenCache[index] = FootballScreen();
          break;
        case 1:
          _screenCache[index] = NewsScreen();
          break;
        case 2:
          _screenCache[index] = LiveMatchesScreen();
          break;
        case 3:
          _screenCache[index] = ProfileScreen();
          break;
      }
    }
    return _screenCache[index]!;
  }

  @override
  Widget build(BuildContext context) {

    Palette.setUpStatusBarThemeMode(ThemeModeHandler.of(context)?.themeMode ?? ThemeMode.light);

    return Scaffold(
      body: _getScreen(_currentIndex),
      bottomNavigationBar: BottomNavigationBar(
        iconSize: 28.0,
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.blue,       
        unselectedItemColor: Colors.grey,

        items: _bottomNavItem
            .map((title, icon) => MapEntry(
                title,
                BottomNavigationBarItem(
                  icon: Icon(icon),
                  label: title
                )))
            .values
            .toList(),
      ),
    );
  }
}
