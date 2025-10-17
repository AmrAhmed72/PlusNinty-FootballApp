import 'package:flutter/cupertino.dart';
import 'package:football/data/helper/network_helper.dart';
import 'package:football/data/model/games_response.dart';
import 'package:football/data/model/scorers_response.dart';
import 'package:football/data/model/team_details_response.dart';
import 'package:football/data/retrofit/api_service.dart';
import 'package:football/domain/domain.dart';
import 'package:football/data/data.dart';


class FootballRemoteDataSourceImpl with FootballRemoteDataSource {
  final ApiService apiService;

  FootballRemoteDataSourceImpl({required this.apiService});

  @override
  Future<Either<Failure, TableResponse>> table (int leagueId) async {
    return await safeApiResult(apiService.standings(leagueId));
  }

  @override
  Future<Either<Failure, GamesResponse>> games (int leagueId) async {
    final currentDate = DateTime.now();
    final yesterday  = currentDate.subtract(Duration(days: 1));
    final next8Days = currentDate.add(Duration(days: 8));

    return await safeApiResult(apiService.games(
        leagueId,
        Utils.dateFormat(yesterday),
        Utils.dateFormat(next8Days)
    ));
  }

  @override
  Future<Either<Failure, ScorersResponse>> scorers(int leagueId) async {
    return await safeApiResult(apiService.scorers(leagueId));
  }

  @override
  Future<Either<Failure, GamesResponse>> liveMatches() async {
    // Try global live matches API first (gets all live matches from all competitions)
    try {
      print('🌍 Trying global live matches API...');
      final globalResult = await safeApiResult(apiService.globalLiveMatches("LIVE"));
      if (globalResult.isRight()) {
        final response = globalResult.getOrElse(() => throw Exception('No value'));
        if (response != null && response.matches != null && response.matches!.isNotEmpty) {
          print('✅ Global live matches API worked! Found ${response.matches!.length} matches');
          return globalResult;
        }
      }
    } catch (e) {
      print('⚠️ Global live matches API failed, falling back to competition-specific API');
    }
    
    // Fallback: Get live matches from major competitions
    print('🔄 Using competition-specific API for live matches...');
    final competitions = [2021, 2014, 2015, 2019, 2017]; // PL, La Liga, Ligue 1, Serie A, Bundesliga
    final List<dynamic> allLiveMatches = [];
    
    for (int competitionId in competitions) {
      try {
        // Add small delay to avoid rate limit
        if (allLiveMatches.isNotEmpty) {
          await Future.delayed(Duration(milliseconds: 300));
        }
        
        final result = await safeApiResult(apiService.liveMatchesForCompetition(competitionId, "LIVE"));
        if (result.isRight()) {
          final response = result.getOrElse(() => throw Exception('No value'));
          if (response != null && response.matches != null && response.matches!.isNotEmpty) {
            // Add live matches from this competition
            for (var match in response.matches!) {
              allLiveMatches.add(match);
            }
          }
        }
      } catch (e) {
        // Continue to try other competitions
        if (e.toString().contains('429')) {
          print('⚠️ Rate limited for live matches, stopping');
          break; // Stop if rate limited
        }
        continue;
      }
    }
    
    // Create combined response with all live matches
    if (allLiveMatches.isNotEmpty) {
      final combinedResponse = GamesResponse();
      combinedResponse.matches = allLiveMatches.cast();
      combinedResponse.competition = null; // Mixed competitions
      return Right(combinedResponse);
    }
    
    // Return empty result if no live matches found
    return Right(GamesResponse(matches: []));
  }

  @override
  Future<Either<Failure, GamesResponse>> todayMatches() async {
    final today = DateTime.now();
    final todayStr = Utils.dateFormat(today);
    
    // Get today's matches from all major competitions
    final competitions = [2021, 2014, 2015, 2019, 2017]; // PL, La Liga, Ligue 1, Serie A, Bundesliga
    final List<dynamic> allTodayMatches = [];
    
    for (int competitionId in competitions) {
      try {
        // Add small delay to avoid rate limit
        if (allTodayMatches.isNotEmpty) {
          await Future.delayed(Duration(milliseconds: 500));
        }
        
        final result = await safeApiResult(apiService.todayMatchesForCompetition(competitionId, todayStr, todayStr));
        if (result.isRight()) {
          final response = result.getOrElse(() => throw Exception('No value'));
          if (response != null && response.matches != null && response.matches!.isNotEmpty) {
            // Add matches with competition info
            for (var match in response.matches!) {
              allTodayMatches.add(match);
            }
          }
        }
      } catch (e) {
        // Continue to next competition if rate limited or error
        if (e.toString().contains('429')) {
          print('⚠️ Rate limited, stopping further requests');
          break; // Stop if rate limited
        }
        continue;
      }
    }
    
    // Create combined response with all today's matches
    if (allTodayMatches.isNotEmpty) {
      final combinedResponse = GamesResponse();
      combinedResponse.matches = allTodayMatches.cast();
      combinedResponse.competition = null; // Mixed competitions
      return Right(combinedResponse);
    }
    
    // Return empty result if no matches found
    return Right(GamesResponse(matches: []));
  }

  @override
  Future<Either<Failure, GamesResponse>> yesterdayMatches() async {
    final yesterday = DateTime.now().subtract(Duration(days: 1));
    final yesterdayStr = Utils.dateFormat(yesterday);
    
    // Get yesterday's matches from major competitions
    final competitions = [2021, 2014, 2015, 2019, 2017];
    final List<dynamic> allMatches = [];
    
    for (int competitionId in competitions) {
      try {
        if (allMatches.isNotEmpty) {
          await Future.delayed(Duration(milliseconds: 500));
        }
        
        final result = await safeApiResult(apiService.todayMatchesForCompetition(competitionId, yesterdayStr, yesterdayStr));
        if (result.isRight()) {
          final response = result.getOrElse(() => throw Exception('No value'));
          if (response != null && response.matches != null && response.matches!.isNotEmpty) {
            for (var match in response.matches!) {
              allMatches.add(match);
            }
          }
        }
      } catch (e) {
        if (e.toString().contains('429')) {
          break;
        }
        continue;
      }
    }
    
    if (allMatches.isNotEmpty) {
      final combinedResponse = GamesResponse();
      combinedResponse.matches = allMatches.cast();
      combinedResponse.competition = null;
      return Right(combinedResponse);
    }
    
    return Right(GamesResponse(matches: []));
  }

  @override
  Future<Either<Failure, GamesResponse>> tomorrowMatches() async {
    final tomorrow = DateTime.now().add(Duration(days: 1));
    final tomorrowStr = Utils.dateFormat(tomorrow);
    
    // Get tomorrow's matches from major competitions
    final competitions = [2021, 2014, 2015, 2019, 2017];
    final List<dynamic> allMatches = [];
    
    for (int competitionId in competitions) {
      try {
        if (allMatches.isNotEmpty) {
          await Future.delayed(Duration(milliseconds: 500));
        }
        
        final result = await safeApiResult(apiService.todayMatchesForCompetition(competitionId, tomorrowStr, tomorrowStr));
        if (result.isRight()) {
          final response = result.getOrElse(() => throw Exception('No value'));
          if (response != null && response.matches != null && response.matches!.isNotEmpty) {
            for (var match in response.matches!) {
              allMatches.add(match);
            }
          }
        }
      } catch (e) {
        if (e.toString().contains('429')) {
          break;
        }
        continue;
      }
    }
    
    if (allMatches.isNotEmpty) {
      final combinedResponse = GamesResponse();
      combinedResponse.matches = allMatches.cast();
      combinedResponse.competition = null;
      return Right(combinedResponse);
    }
    
    return Right(GamesResponse(matches: []));
  }

  @override
  Future<Either<Failure, GamesResponse>> weekMatches() async {
    // Not needed for now, can be added later
    return Right(GamesResponse(matches: []));
  }

  @override
  Future<Either<Failure, TeamDetailsResponse>> teamDetails(int teamId) async {
    return await safeApiResult(apiService.teamDetails(teamId));
  }

}