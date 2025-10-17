import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:football/viewmodel/team_details_provider.dart';
import 'package:football/viewmodel/base_viewmodel.dart';
import 'package:football/widgets/player_card.dart';
import 'package:provider/provider.dart';

class TeamDetailsScreen extends StatefulWidget {
  final int teamId;
  const TeamDetailsScreen({super.key, required this.teamId});

  @override
  State<TeamDetailsScreen> createState() => _TeamDetailsScreenState();
}

class _TeamDetailsScreenState extends State<TeamDetailsScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    Future.microtask(() =>
        Provider.of<TeamDetailsProvider>(context, listen: false)
            .fetchTeamDetails(widget.teamId));
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<TeamDetailsProvider>(
        builder: (context, provider, _) {
          if (provider.state == ViewState.loading) {
            return const Scaffold(
              appBar: null,
              body: Center(child: CircularProgressIndicator()),
            );
          }

          if (provider.failure != null) {
            return Scaffold(
              appBar: AppBar(title: const Text('Team Details')),
              body: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.error_outline,
                      size: 64,
                      color: Colors.grey[400],
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Error loading team details',
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.grey[600],
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      provider.failure!.message,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[500],
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () => provider.fetchTeamDetails(widget.teamId),
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              ),
            );
          }

          final team = provider.teamDetails;
          if (team == null) {
            return Scaffold(
              appBar: AppBar(title: const Text('Team Details')),
              body: const Center(child: Text('No team data available')),
            );
          }

          return Scaffold(
            body: NestedScrollView(
              headerSliverBuilder: (context, innerBoxIsScrolled) {
                return [
                  SliverAppBar(
                    expandedHeight: 200,
                    pinned: true,
                    flexibleSpace: FlexibleSpaceBar(
                      title: Text(
                        team.name ?? 'Team',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          shadows: [
                            Shadow(
                              offset: Offset(1, 1),
                              blurRadius: 3,
                              color: Colors.black54,
                            ),
                          ],
                        ),
                      ),
                      background: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.blue.shade400,
                              Colors.blue.shade800,
                            ],
                          ),
                        ),
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              if (team.crest != null && team.crest!.isNotEmpty)
                                CachedNetworkImage(
                                  imageUrl: team.crest!,
                                  width: 80,
                                  height: 80,
                                  placeholder: (context, url) =>
                                      const Icon(Icons.sports_soccer, size: 80, color: Colors.white),
                                  errorWidget: (context, url, error) =>
                                      const Icon(Icons.sports_soccer, size: 80, color: Colors.white),
                                )
                              else
                                const Icon(Icons.sports_soccer, size: 80, color: Colors.white),
                              const SizedBox(height: 60), // Space for title
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ];
              },
              body: Column(
                children: [
                  // Team Info Card
                  Card(
                    margin: const EdgeInsets.all(16),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (team.venue != null) ...[
                            Row(
                              children: [
                                const Icon(Icons.stadium, size: 20),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    'Stadium: ${team.venue}',
                                    style: const TextStyle(fontSize: 16),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                          ],
                          if (team.coach?.name != null) ...[
                            Row(
                              children: [
                                const Icon(Icons.person, size: 20),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    'Coach: ${team.coach!.name}',
                                    style: const TextStyle(fontSize: 16),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                          ],
                          if (team.founded != null) ...[
                            Row(
                              children: [
                                const Icon(Icons.calendar_today, size: 20),
                                const SizedBox(width: 8),
                                Text(
                                  'Founded: ${team.founded}',
                                  style: const TextStyle(fontSize: 16),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                          ],
                          if (team.clubColors != null) ...[
                            Row(
                              children: [
                                const Icon(Icons.palette, size: 20),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    'Colors: ${team.clubColors}',
                                    style: const TextStyle(fontSize: 16),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                  
                  // Squad Tabs
                  TabBar(
                    controller: _tabController,
                    isScrollable: true,
                    tabs: [
                      Tab(text: 'GK (${provider.goalkeepers.length})'),
                      Tab(text: 'DEF (${provider.defenders.length})'),
                      Tab(text: 'MID (${provider.midfielders.length})'),
                      Tab(text: 'FWD (${provider.forwards.length})'),
                    ],
                  ),
                  
                  // Squad List
                  Expanded(
                    child: TabBarView(
                      controller: _tabController,
                      children: [
                        _buildPlayersList(provider.goalkeepers, provider),
                        _buildPlayersList(provider.defenders, provider),
                        _buildPlayersList(provider.midfielders, provider),
                        _buildPlayersList(provider.forwards, provider),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildPlayersList(players, TeamDetailsProvider provider) {
    if (players.isEmpty) {
      return const Center(
        child: Text(
          'No players in this position',
          style: TextStyle(fontSize: 16, color: Colors.grey),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.only(top: 8),
      itemCount: players.length,
      itemBuilder: (context, index) {
        return PlayerCard(
          player: players[index],
          getPositionDisplayName: provider.getPositionDisplayName,
          getPlayerAge: provider.getPlayerAge,
        );
      },
    );
  }
}
