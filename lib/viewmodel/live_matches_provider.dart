import 'package:football/domain/repository/football_repository.dart';
import 'package:football/model/match.dart';
import 'package:football/viewmodel/base_viewmodel.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LiveMatchesProvider extends BaseViewModel {
  final FootballRepository footballRepository;

  LiveMatchesProvider(this.footballRepository);

  List<Match> _liveMatches = <Match>[];
  List<Match> get liveMatches => _liveMatches;

  List<Match> _todayMatches = <Match>[];
  List<Match> get todayMatches => _todayMatches;

  List<Match> _yesterdayMatches = <Match>[];
  List<Match> get yesterdayMatches => _yesterdayMatches;

  List<Match> _tomorrowMatches = <Match>[];
  List<Match> get tomorrowMatches => _tomorrowMatches;

  bool _isRefreshing = false;
  bool get isRefreshing => _isRefreshing;
  
  bool _hasCache = false;
  bool get hasCache => _hasCache;

  // Cache duration: 5 minutes
  static const int CACHE_DURATION_MINUTES = 5;

  Future<bool> _shouldFetchFromAPI() async {
    final prefs = await SharedPreferences.getInstance();
    final lastFetchTime = prefs.getInt('matches_last_fetch_time');
    
    if (lastFetchTime == null) {
      print('📦 No cache found - fetching from API');
      return true;
    }
    
    final now = DateTime.now().millisecondsSinceEpoch;
    final diff = now - lastFetchTime;
    final diffMinutes = diff / (1000 * 60);
    
    if (diffMinutes > CACHE_DURATION_MINUTES) {
      print('⏰ Cache expired (${diffMinutes.toStringAsFixed(1)} min) - fetching from API');
      return true;
    }
    
    print('✅ Using cache (${diffMinutes.toStringAsFixed(1)} min old)');
    return false;
  }

  Future<void> _updateCacheTime() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('matches_last_fetch_time', DateTime.now().millisecondsSinceEpoch);
    print('💾 Cache time updated');
  }

  void fetchAllMatches({bool forceRefresh = false}) async {
    print('📅 Fetching all matches...');
    
    // Check if we should use cache
    if (!forceRefresh && await _shouldFetchFromAPI() == false) {
      // Try to load from cache first
      setViewState(ViewState.loading);
      // For now, just fetch from API
      // TODO: Implement actual cache loading from Hive
      _hasCache = false;
    }
    
    setViewState(ViewState.loading);

    // Fetch all matches in parallel
    await Future.wait([
      _fetchLiveMatches(),
      _fetchTodayMatches(),
      _fetchYesterdayMatches(),
      _fetchTomorrowMatches(),
    ]);

    // Update cache time
    await _updateCacheTime();
    
    setViewState(ViewState.loaded);
    print('✅ All matches fetched successfully');
  }

  Future<void> _fetchLiveMatches() async {
    final result = await footballRepository.fetchLiveMatches();
    result.fold(
      (l) => setError(l),
      (r) {
        _liveMatches = r;
        notifyListeners();
      },
    );
  }

  Future<void> _fetchTodayMatches() async {
    final result = await footballRepository.fetchTodayMatches();
    result.fold(
      (l) => {}, // Don't show error for today matches, just empty list
      (r) {
        _todayMatches = r;
        notifyListeners();
      },
    );
  }

  Future<void> _fetchYesterdayMatches() async {
    final result = await footballRepository.fetchYesterdayMatches();
    result.fold(
      (l) => {},
      (r) {
        _yesterdayMatches = r;
        notifyListeners();
      },
    );
  }

  Future<void> _fetchTomorrowMatches() async {
    final result = await footballRepository.fetchTomorrowMatches();
    result.fold(
      (l) => {},
      (r) {
        _tomorrowMatches = r;
        notifyListeners();
      },
    );
  }

  void refreshAllMatches() async {
    print('🔄 Force refreshing matches...');
    _isRefreshing = true;
    notifyListeners();

    // Fetch all matches in parallel
    await Future.wait([
      _fetchLiveMatches(),
      _fetchTodayMatches(),
      _fetchYesterdayMatches(),
      _fetchTomorrowMatches(),
    ]);

    // Update cache time
    await _updateCacheTime();

    _isRefreshing = false;
    notifyListeners();
    print('✅ All matches refreshed successfully');
  }

  // Keep old methods for backward compatibility
  void fetchLiveMatches() => fetchAllMatches();
  void refreshLiveMatches() => refreshAllMatches();
}
