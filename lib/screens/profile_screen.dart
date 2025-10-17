import 'package:flutter/material.dart';
import 'package:football/config/palette.dart';
import 'package:football/model/league.dart';
import 'package:football/widgets/sliver_custom_appbar.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:theme_mode_handler/theme_mode_handler.dart';
import 'package:hive_flutter/hive_flutter.dart';

class ProfileScreen extends StatefulWidget {
  @override
  _ProfileScreenState createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late Box _favoritesBox;
  List<int> _favoriteLeagues = [];
  List<int> _favoriteTeams = [];

  @override
  void initState() {
    super.initState();
    _initFavorites();
  }

  Future<void> _initFavorites() async {
    _favoritesBox = await Hive.openBox('favorites');
    setState(() {
      _favoriteLeagues = List<int>.from(_favoritesBox.get('leagues', defaultValue: []));
      _favoriteTeams = List<int>.from(_favoritesBox.get('teams', defaultValue: []));
    });
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final themeMode = ThemeModeHandler.of(context)?.themeMode ?? ThemeMode.light;
    return Scaffold(
      body: CustomScrollView(
        slivers: <Widget>[
          SliverCustomAppBar(
              flexibleTitle: "My Teams",
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    _isDarkMode(context) ? Icons.dark_mode : Icons.light_mode,
                    size: 20,
                  ),
                  SizedBox(width: 8),
                  Switch.adaptive(
                    value: _isDarkMode(context),
                    onChanged: (value) {
                      _setTheme(value, context);
                    },
                    activeColor: Colors.white,
                    inactiveThumbColor: Colors.grey,
                  ),
                ],
              )),
          SliverPadding(
            padding: EdgeInsets.all(16.0),
            sliver: SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  // Favorite Leagues Section
                  Row(
                    children: [
                      Icon(Icons.star, color: Colors.amber, size: 24),
                      SizedBox(width: 8),
                      Text(
                        "Favorite Leagues",
                        style: textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 16),
                  _favoriteLeagues.isEmpty
                      ? Card(
                          child: Padding(
                            padding: EdgeInsets.all(32),
                            child: Center(
                              child: Column(
                                children: [
                                  Icon(Icons.sports_soccer,
                                      size: 48, color: Colors.grey),
                                  SizedBox(height: 16),
                                  Text(
                                    "No favorite leagues yet",
                                    style: TextStyle(color: Colors.grey),
                                  ),
                                  SizedBox(height: 8),
                                  Text(
                                    "Tap the star icon on any league to add it here",
                                    style: TextStyle(
                                        color: Colors.grey, fontSize: 12),
                                    textAlign: TextAlign.center,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        )
                      : Column(
                          children: _favoriteLeagues.map((leagueId) {
                            final league = _getLeagueById(leagueId);
                            if (league == null) return SizedBox.shrink();
                            return Card(
                              margin: EdgeInsets.only(bottom: 8),
                              child: ListTile(
                                leading: Image.network(
                                  league.emblemUrl,
                                  width: 40,
                                  height: 40,
                                  errorBuilder: (context, error, stackTrace) =>
                                      Icon(Icons.sports_soccer),
                                ),
                                title: Text(league.name),
                                trailing: IconButton(
                                  icon: Icon(Icons.star, color: Colors.amber),
                                  onPressed: () => _toggleFavoriteLeague(leagueId),
                                ),
                                onTap: () {
                                  Navigator.pushNamed(context, '/footballDetails',
                                      arguments: league);
                                },
                              ),
                            );
                          }).toList(),
                        ),
                  SizedBox(height: 32),
                  // Favorite Teams Section
                  Row(
                    children: [
                      Icon(Icons.star, color: Colors.amber, size: 24),
                      SizedBox(width: 8),
                      Text(
                        "Favorite Teams",
                        style: textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 16),
                  Card(
                    child: Padding(
                      padding: EdgeInsets.all(32),
                      child: Center(
                        child: Column(
                          children: [
                            Icon(Icons.shield, size: 48, color: Colors.grey),
                            SizedBox(height: 16),
                            Text(
                              "Coming Soon",
                              style: TextStyle(color: Colors.grey),
                            ),
                            SizedBox(height: 8),
                            Text(
                              "Favorite teams feature will be available soon",
                              style:
                                  TextStyle(color: Colors.grey, fontSize: 12),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  League? _getLeagueById(int id) {
    final leagues = [
      League(
        id: 2021, 
        name: "Premier League", 
        area: "England",
        emblemUrl: "https://crests.football-data.org/PL.png",
        currentMatchday: 0,
        code: "PL"
      ),
      League(
        id: 2014, 
        name: "La Liga", 
        area: "Spain",
        emblemUrl: "https://crests.football-data.org/laliga.png",
        currentMatchday: 0,
        code: "PD"
      ),
      League(
        id: 2015, 
        name: "Ligue 1", 
        area: "France",
        emblemUrl: "https://crests.football-data.org/FL1.png",
        currentMatchday: 0,
        code: "FL1"
      ),
      League(
        id: 2019, 
        name: "Serie A", 
        area: "Italy",
        emblemUrl: "https://crests.football-data.org/SA.png",
        currentMatchday: 0,
        code: "SA"
      ),
      League(
        id: 2002, 
        name: "Bundesliga", 
        area: "Germany",
        emblemUrl: "https://crests.football-data.org/BL1.png",
        currentMatchday: 0,
        code: "BL1"
      ),
    ];
    try {
      return leagues.firstWhere((league) => league.id == id);
    } catch (e) {
      return null;
    }
  }

  void _toggleFavoriteLeague(int leagueId) {
    setState(() {
      if (_favoriteLeagues.contains(leagueId)) {
        _favoriteLeagues.remove(leagueId);
      } else {
        _favoriteLeagues.add(leagueId);
      }
      _favoritesBox.put('leagues', _favoriteLeagues);
    });
  }

  bool _setTheme(bool isDarkMode, BuildContext context) {
    var theme;
    if (isDarkMode) {
      theme = ThemeMode.dark;
    } else {
      theme = ThemeMode.light;
    }
    ThemeModeHandler.of(context)?.saveThemeMode(theme);
    Palette.setUpStatusBarThemeMode(theme);
    return isDarkMode;
  }

  bool _isDarkMode(BuildContext context) {
    var theme = ThemeModeHandler.of(context)?.themeMode ?? ThemeMode.light;
    if (theme == ThemeMode.dark) {
      return true;
    } else {
      return false;
    }
  }
}
