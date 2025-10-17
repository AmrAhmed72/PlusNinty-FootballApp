import 'package:flutter/material.dart';
import 'package:football/viewmodel/live_matches_provider.dart';
import 'package:football/viewmodel/base_viewmodel.dart';
import 'package:football/widgets/live_match_card.dart';
import 'package:football/widgets/today_match_card.dart';
import 'package:football/widgets/enhanced_match_card.dart';
import 'package:football/widgets/shimmer_loading.dart';
import 'package:football/widgets/empty_state.dart';
import 'package:provider/provider.dart';

class LiveMatchesScreen extends StatefulWidget {
  const LiveMatchesScreen({super.key});

  @override
  State<LiveMatchesScreen> createState() => _LiveMatchesScreenState();
}

class _LiveMatchesScreenState extends State<LiveMatchesScreen> with AutomaticKeepAliveClientMixin {
  bool _hasLoaded = false;

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    // Don't auto-fetch on init to save API calls
    // Will fetch when widget becomes visible
  }

  void _loadDataIfNeeded() {
    if (!_hasLoaded && mounted) {
      _hasLoaded = true;
      print('📱 Matches tab opened - fetching data...');
      Future.microtask(() =>
          Provider.of<LiveMatchesProvider>(context, listen: false)
              .fetchAllMatches());
    }
  }

  @override
  Widget build(BuildContext context) {
    super.build(context); // Required for AutomaticKeepAliveClientMixin
    
    // Load data when widget is actually visible
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadDataIfNeeded();
    });
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Football Matches'),
        actions: [
          Consumer<LiveMatchesProvider>(
            builder: (context, provider, _) {
              return IconButton(
                icon: provider.isRefreshing
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.refresh),
                onPressed: provider.isRefreshing
                    ? null
                    : () => provider.refreshAllMatches(),
              );
            },
          ),
        ],
      ),
      body: Consumer<LiveMatchesProvider>(
        builder: (context, provider, _) {
          if (provider.state == ViewState.loading) {
            return ListView.builder(
              itemCount: 5,
              itemBuilder: (context, index) => const MatchCardShimmer(),
            );
          }

          if (provider.failure != null) {
            return ErrorState(
              message: provider.failure!.message,
              onRetry: () => provider.fetchAllMatches(),
            );
          }

          final liveMatches = provider.liveMatches;
          final todayMatches = provider.todayMatches;
          final yesterdayMatches = provider.yesterdayMatches;
          final tomorrowMatches = provider.tomorrowMatches;

          if (liveMatches.isEmpty && todayMatches.isEmpty && yesterdayMatches.isEmpty && tomorrowMatches.isEmpty) {
            return EmptyState(
              icon: Icons.sports_soccer,
              title: 'No matches available',
              message: 'Check back later for live and scheduled matches',
              actionLabel: 'Refresh',
              onAction: () => provider.refreshAllMatches(),
            );
          }

          return RefreshIndicator(
            onRefresh: () async => provider.refreshAllMatches(),
            child: CustomScrollView(
              slivers: [
                // Live Matches Section
                if (liveMatches.isNotEmpty) ...[
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.red,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Text(
                              'LIVE',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'Live Matches (${liveMatches.length})',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        return LiveMatchCard(match: liveMatches[index]);
                      },
                      childCount: liveMatches.length,
                    ),
                  ),
                ],
                
                // Today's Matches Section
                if (todayMatches.isNotEmpty) ...[
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.fromLTRB(16, liveMatches.isNotEmpty ? 24 : 16, 16, 8),
                      child: Row(
                        children: [
                          const Icon(Icons.today, size: 20),
                          const SizedBox(width: 8),
                          Text(
                            'Today\'s Matches (${todayMatches.length})',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        return EnhancedMatchCard(match: todayMatches[index]);
                      },
                      childCount: todayMatches.length,
                    ),
                  ),
                ],
                
                // Tomorrow's Matches Section
                if (tomorrowMatches.isNotEmpty) ...[
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
                      child: Row(
                        children: [
                          const Icon(Icons.event, size: 20),
                          const SizedBox(width: 8),
                          Text(
                            'Tomorrow\'s Matches (${tomorrowMatches.length})',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        return EnhancedMatchCard(match: tomorrowMatches[index]);
                      },
                      childCount: tomorrowMatches.length,
                    ),
                  ),
                ],
                
                // Yesterday's Matches Section
                if (yesterdayMatches.isNotEmpty) ...[
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
                      child: Row(
                        children: [
                          const Icon(Icons.history, size: 20),
                          const SizedBox(width: 8),
                          Text(
                            'Yesterday\'s Matches (${yesterdayMatches.length})',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        return EnhancedMatchCard(match: yesterdayMatches[index]);
                      },
                      childCount: yesterdayMatches.length,
                    ),
                  ),
                ],
              ],
            ),
          );
        },
      ),
    );
  }
}
