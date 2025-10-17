import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:football/model/league.dart';
import 'package:football/model/team.dart' as ModelTeam;
import 'package:football/utils/custom_route.dart';
import 'package:football/viewmodel/provider.dart';
import 'package:football/widgets/widget.dart';
import 'package:provider/provider.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../screen.dart';

class FootballDetailsScreen extends StatefulWidget {
  final League league;

  FootballDetailsScreen(this.league);

  @override
  _FootballDetailsScreenState createState() => _FootballDetailsScreenState();
}

class _FootballDetailsScreenState extends State<FootballDetailsScreen> {
  late Box _favoritesBox;
  bool _isFavorite = false;

  @override
  void initState() {
    super.initState();
    _initFavorites();
    Future.delayed(Duration.zero, () {
      Provider.of<FootballProvider>(context, listen: false)
          .fetchTable(widget.league.id);
      Provider.of<FootballProvider>(context, listen: false)
          .fetchGames(widget.league.id);
    });
  }

  Future<void> _initFavorites() async {
    _favoritesBox = await Hive.openBox('favorites');
    setState(() {
      List<int> favoriteLeagues = List<int>.from(_favoritesBox.get('leagues', defaultValue: []));
      _isFavorite = favoriteLeagues.contains(widget.league.id);
    });
  }

  void _toggleFavorite() {
    setState(() {
      List<int> favoriteLeagues = List<int>.from(_favoritesBox.get('leagues', defaultValue: []));
      if (_isFavorite) {
        favoriteLeagues.remove(widget.league.id);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${widget.league.name} removed from favorites'),
            duration: Duration(seconds: 2),
          ),
        );
      } else {
        favoriteLeagues.add(widget.league.id);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${widget.league.name} added to favorites'),
            duration: Duration(seconds: 2),
            action: SnackBarAction(
              label: 'VIEW',
              onPressed: () {
                // Navigate to My Teams tab (index 3)
                Navigator.of(context).popUntil((route) => route.isFirst);
              },
            ),
          ),
        );
      }
      _isFavorite = !_isFavorite;
      _favoritesBox.put('leagues', favoriteLeagues);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: <Widget>[
        Scaffold(
          body: Consumer<FootballProvider>(
              builder: (buildContext, provider, child) {
                final teams = provider.teams(widget.league.id);
                if (provider.failure != null) {
                  Util.showSnackBar(
                      context, provider.failure!.message, () {
                    provider.fetchTable(widget.league.id);
                    provider.fetchGames(widget.league.id);
                  });
                }
            return CustomScrollView(
              slivers: <Widget>[
                SliverCustomAppBar(
                    title: widget.league.name,
                    iconLeading: Icons.arrow_back_ios,
                    onLeadingTap: () {
                      Navigator.pop(context);
                    },
                    trailing: IconButton(
                      icon: Icon(
                        _isFavorite ? Icons.star : Icons.star_border,
                        color: _isFavorite ? Colors.amber : null,
                        size: 28,
                      ),
                      onPressed: _toggleFavorite,
                      tooltip: _isFavorite ? 'Remove from favorites' : 'Add to favorites',
                    )),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        vertical: 15, horizontal: 20),
                    child: CustomSearchBar(
                      onTapSearch: () => Navigator.of(context)
                          .push(Util.slideUpRoute(SearchScreen())),
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: Container(
                    height: 90.0,
                    child: _teamsWidget(teams),
                  )
                ),
                //LIVE HIGHLIGHTS TEXT
                SliverToBoxAdapter(
                  child: provider.liveMatch.isEmpty ? SizedBox.shrink() :
                  Padding(
                          padding: const EdgeInsets.symmetric(
                              vertical: 20, horizontal: 20.0),
                          child: Row(
                            children: <Widget>[
                              Container(
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 2.0, horizontal: 4.0),
                                  decoration: BoxDecoration(
                                      color: Colors.red,
                                      borderRadius: BorderRadius.circular(3.0)),
                                  child: const Text(
                                    "Live",
                                    style: TextStyle(
                                        fontWeight: FontWeight.w500,
                                        color: Colors.white),
                                  )),
                              const SizedBox(width: 6.0),
                              const ListHeader(headerTitle: "Live Highlights")
                            ],
                          ),
                        ),
                ),
                SliverToBoxAdapter(
                  child: provider.liveMatch.isEmpty
                      ? SizedBox.shrink()
                      : Container(
                          height: 250,
                          child: ListView.builder(
                              physics: ClampingScrollPhysics(),
                              padding: EdgeInsets.symmetric(
                                  vertical: 17.0, horizontal: 10.0),
                              scrollDirection: Axis.horizontal,
                              itemCount: provider.liveMatch.length,
                              itemBuilder: (context, index) => Padding(
                                  padding:
                                      EdgeInsets.symmetric(horizontal: 12.0),
                                  child: LiveMatchItem(
                                      match: provider.liveMatch[index]))),
                        ),
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 18, horizontal: 20),
                    child: Column(
                      children: [
                        ListHeader(
                          headerTitle: "Top Scorers",
                          onTrailingTap: () {
                            Navigator.of(context)
                                .pushNamed('/scorers', arguments: widget.league);
                          },
                          trailingTitle: "See All",
                        ),
                        SizedBox(height: 12),
                        ListHeader(
                          headerTitle: "All games",
                          onTrailingTap: () {
                            Navigator.of(context)
                                .pushNamed("/table", arguments: widget.league);
                          },
                          trailingTitle: teams.isNotEmpty ? "See Table" : "",
                        ),
                      ],
                    ),
                  ),
                ),
                SliverList(
                    delegate: SliverChildBuilderDelegate(
                  (context, index) => Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal: 18.0, vertical: 12.0),
                      child: MatchItem(match: provider.nonLiveMatch[index])),
                  childCount: provider.nonLiveMatch.length,
                ))
              ],
            );
          }),
        ),
        Consumer<FootballProvider>(
            builder: (buildContext, footballProvider, child) {
          return Visibility(
            visible: footballProvider.state == ViewState.loading,
            child: SpinKitSquareCircle(
              color: Theme.of(context).colorScheme.secondary,
              size: 50.0,
            ),
          );
        })
      ],
    );
  }

  Widget _teamsWidget(List<ModelTeam.Team> teams) {
    return ListView.builder(
        physics: ClampingScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: 16.0),
        scrollDirection: Axis.horizontal,
        itemCount: teams.length,
        itemBuilder: (BuildContext context, int index) => Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10.0),
              child: RoundImage(
                  imageUrl: teams[index].emblemUrl ?? '',
                  isElevated: true,
                  onTap: () {}),
            ));
  }
}
