import 'package:dartz/dartz.dart';
import 'package:football/data/model/games_response.dart';
import 'package:football/data/model/scorers_response.dart';
import 'package:football/data/model/team_details_response.dart';
import 'package:football/domain/domain.dart';
import 'package:football/data/data.dart';

abstract mixin class FootballRemoteDataSource {
  Future<Either<Failure, TableResponse>> table (int leagueId);
  Future<Either<Failure, GamesResponse>> games (int leagueId);
  Future<Either<Failure, ScorersResponse>> scorers (int leagueId);
  Future<Either<Failure, GamesResponse>> liveMatches ();
  Future<Either<Failure, GamesResponse>> todayMatches ();
  Future<Either<Failure, GamesResponse>> yesterdayMatches ();
  Future<Either<Failure, GamesResponse>> tomorrowMatches ();
  Future<Either<Failure, GamesResponse>> weekMatches ();
  Future<Either<Failure, TeamDetailsResponse>> teamDetails (int teamId);
}