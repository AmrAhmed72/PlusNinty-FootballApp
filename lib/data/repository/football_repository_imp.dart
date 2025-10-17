import 'package:football/data/datasource/footbal/football_local_data_source.dart';
import 'package:football/data/datasource/footbal/football_remote_datasource.dart';
import 'package:football/data/model/games_local.dart';
import 'package:football/domain/domain.dart';
import 'package:football/data/model/league_table_local.dart';
import 'package:football/data/data.dart';
import 'package:football/model/match.dart';
import 'package:football/model/table_item.dart';
import 'package:football/model/team.dart' as ModelTeam;

import '../model/games_response.dart';

class FootballRepositoryImp implements FootballRepository {
  final FootballRemoteDataSource footballRemoteDataSource;
  final FootballLocalDataSourceImpl footballLocalDataSourceImpl;

  FootballRepositoryImp(this.footballRemoteDataSource, this.footballLocalDataSourceImpl);

  @override
  Future<Either<Failure, int>> fetchTable(int leagueId) async {

    Either<Failure, int> saveResult;

    final apiResult = await footballRemoteDataSource.table(leagueId);

    if (apiResult.isRight()) {
      final response = apiResult.getOrElse(() => throw Exception('No value'));
      if (response != null && response.standings != null) {
        await footballLocalDataSourceImpl.saveTeams(LeagueTableLocal.fromTable(response));
        saveResult = Right(1);
      } else
        saveResult = left(Failure(message: "Empty table"));
    } else
      saveResult = apiResult.fold((l) => Left(l), (r) => Left(Failure(message: "Error")));

    return saveResult;
  }

  @override
  Future<Either<Failure, List<Match>>> fetchGames(int leagueId) async {

    Either<Failure, List<Match>> saveResult;

    final apiResult = await footballRemoteDataSource.games(leagueId);

    if (apiResult.isRight()) {
      final response = apiResult.getOrElse(() => throw Exception('No value'));
      if (response != null && response.matches != null && response.competition != null) {
        final games = response.matches!.map((element) {
          // Use crest from API v4 response directly
          final homeTeamLogo = element.homeTeam?.crest ?? footballLocalDataSourceImpl.teamLogo(element.homeTeam?.id ?? 0);
          final awayTeamLogo = element.awayTeam?.crest ?? footballLocalDataSourceImpl.teamLogo(element.awayTeam?.id ?? 0);

          //This implementation have diverge to being online first
          final local = GamesLocal.fromMatches(response.competition!, element, homeTeamLogo, awayTeamLogo);
          return Match.fromGamesLocal(local);
        }).toList();
        saveResult = Right(games);
      } else saveResult = left(Failure(message: "Empty game"));
    } else saveResult = apiResult.fold((l) => Left(l), (r) => Left(Failure(message: "Error")));

    return saveResult;
  }

  @override
  Future<Either<Failure, dynamic>> fetchScorers(int leagueId) async {
    print('⚽ Fetching top scorers for league $leagueId...');
    return await footballRemoteDataSource.scorers(leagueId);
  }

  @override
  Future<Either<Failure, List<Match>>> fetchLiveMatches() async {
    print('🔴 Fetching live matches...');
    Either<Failure, List<Match>> saveResult;

    final apiResult = await footballRemoteDataSource.liveMatches();

    if (apiResult.isRight()) {
      final response = apiResult.getOrElse(() => throw Exception('No value'));
      if (response != null && response.matches != null) {
        final games = response.matches!.map((element) {
          // Use crest from API v4 response directly
          final homeTeamLogo = element.homeTeam?.crest ?? '';
          final awayTeamLogo = element.awayTeam?.crest ?? '';

          // Create a default competition if response.competition is null
          final matchCompetition = response.competition ?? Competition(
            id: 0,
            name: "Live Matches",
            code: "LIVE"
          );
          final local = GamesLocal.fromMatches(matchCompetition, element, homeTeamLogo, awayTeamLogo);
          return Match.fromGamesLocal(local);
        }).toList();
        saveResult = Right(games);
      } else saveResult = left(Failure(message: "No live matches"));
    } else saveResult = apiResult.fold((l) => Left(l), (r) => Left(Failure(message: "Error")));

    return saveResult;
  }

  @override
  Future<Either<Failure, List<Match>>> fetchTodayMatches() async {
    print('📅 Fetching today matches...');
    Either<Failure, List<Match>> saveResult;

    final apiResult = await footballRemoteDataSource.todayMatches();

    if (apiResult.isRight()) {
      final response = apiResult.getOrElse(() => throw Exception('No value'));
      if (response != null && response.matches != null) {
        final games = response.matches!.map((element) {
          // Use crest from API v4 response directly
          final homeTeamLogo = element.homeTeam?.crest ?? '';
          final awayTeamLogo = element.awayTeam?.crest ?? '';

          // Create a default competition if response.competition is null
          final matchCompetition = response.competition ?? Competition(
            id: 0,
            name: "Today's Matches",
            code: "TODAY"
          );
          final local = GamesLocal.fromMatches(matchCompetition, element, homeTeamLogo, awayTeamLogo);
          return Match.fromGamesLocal(local);
        }).toList();
        saveResult = Right(games);
      } else saveResult = left(Failure(message: "No matches today"));
    } else saveResult = apiResult.fold((l) => Left(l), (r) => Left(Failure(message: "Error")));

    return saveResult;
  }

  @override
  Future<Either<Failure, List<Match>>> fetchYesterdayMatches() async {
    print('📅 Fetching yesterday matches...');
    return await _fetchMatchesByDate(await footballRemoteDataSource.yesterdayMatches());
  }

  @override
  Future<Either<Failure, List<Match>>> fetchTomorrowMatches() async {
    print('📅 Fetching tomorrow matches...');
    return await _fetchMatchesByDate(await footballRemoteDataSource.tomorrowMatches());
  }

  Future<Either<Failure, List<Match>>> _fetchMatchesByDate(Either<Failure, GamesResponse> apiResult) async {
    Either<Failure, List<Match>> saveResult;

    if (apiResult.isRight()) {
      final response = apiResult.getOrElse(() => throw Exception('No value'));
      if (response != null && response.matches != null) {
        final games = response.matches!.map((element) {
          final homeTeamLogo = element.homeTeam?.crest ?? '';
          final awayTeamLogo = element.awayTeam?.crest ?? '';

          final matchCompetition = response.competition ?? Competition(
            id: 0,
            name: "Matches",
            code: "MATCH"
          );
          final local = GamesLocal.fromMatches(matchCompetition, element, homeTeamLogo, awayTeamLogo);
          return Match.fromGamesLocal(local);
        }).toList();
        saveResult = Right(games);
      } else saveResult = left(Failure(message: "No matches"));
    } else saveResult = apiResult.fold((l) => Left(l), (r) => Left(Failure(message: "Error")));

    return saveResult;
  }

  @override
  Future<Either<Failure, dynamic>> fetchTeamDetails(int teamId) async {
    print('🏟️ Fetching team details for team $teamId...');
    return await footballRemoteDataSource.teamDetails(teamId);
  }

  @override
  List<ModelTeam.Team> getLeagueTeam(int leagueId) {
    return footballLocalDataSourceImpl.getLeagueTeam(leagueId).map((e) =>
        ModelTeam.Team.fromTeamLocal(e)).toList();
  }

  @override
  List<TableItem> getLeagueTable(int leagueId) {
    return footballLocalDataSourceImpl.getLeagueTeam(leagueId).map((e) =>
        TableItem.fromTeamLocal(e)).toList();
  }

  @override
  List<ModelTeam.Team> topTeams() => footballLocalDataSourceImpl.topTeams().map((e) =>
      ModelTeam.Team.fromTeamLocal(e)).toList();

}