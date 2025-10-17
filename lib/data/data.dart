import 'package:football/model/league.dart';
import 'package:football/model/match.dart';
import 'package:football/model/news.dart';
import 'package:football/model/table_item.dart';
import 'package:football/model/team.dart';
import 'package:football/model/user.dart';

export 'package:football/data/model/news_response.dart';
export 'package:football/data/model/table_response.dart';
export 'package:football/data/datasource/footbal/news_remote_datasource.dart';
export 'package:football/data/datasource/footbal/football_remote_datasource.dart';
export 'package:football/data/model/articles_remote.dart';
export 'package:football/data/model/table_response.dart';

final User  user = User(
  name: "Amr",  // غير الاسم هنا
  nickName: "Elbakary",  // غير اللقب هنا
  avatar: ""  // حط رابط صورتك هنا
);

final leagues = [
  League(id: 2021, area: "England", name: "Premier League", emblemUrl: "https://crests.football-data.org/PL.png", currentMatchday: 5),
  League(id: 2014, area: "Spain", name: "La Liga", emblemUrl: "https://crests.football-data.org/PD.png", currentMatchday: 7),
  League(id: 2015, area: "France", name: "Ligue 1", emblemUrl: "https://crests.football-data.org/FL1.png", currentMatchday: 8),
  League(id: 2019, area: "Italy", name: "Serie A", emblemUrl: "https://crests.football-data.org/SA.png", currentMatchday: 4),
  League(id: 2002, area: "Germany", name: "Bundesliga", emblemUrl: "https://crests.football-data.org/BL1.png", currentMatchday: 5),
  League(id: 2001, area: "Europe", name: "UEFA Champions League", emblemUrl: "https://crests.football-data.org/CL.png", currentMatchday: 1),
];

// top teams can be filtered/deduced from each league by their position(first and/or second postion) on their league
//or top teams could be as a result of their point divided by number of games played (kind of)
final topTeams = [
  Team(id: 258, leauge: "England", name: "Chelsea", emblemUrl: "https://crests.football-data.org/61.png", position: 1),
  Team(id: 259, leauge: "England", name: "Man City", emblemUrl: "https://crests.football-data.org/65.png", position: 2),
  Team(id: 259, leauge: "France", name: "Paris Saint-Germain", emblemUrl: "https://crests.football-data.org/524.png", position: 1),
  Team(id: 200, leauge: "La Liga", name: "Real Madrid", emblemUrl: "https://crests.football-data.org/86.png", position: 1),
];

final liveMatch = [
  Match(id: 1, homeImageUrl: "https://crests.football-data.org/61.png",
      awayImageUrl: "https://crests.football-data.org/65.png",
      currentMinute: "15", isLive: true,
      league: "UEFA Champions League", homeTeam: "Chelsea", awayTeam: "Man City", homeScore: 2, awayScore: 3, playTime: "13:30", playDate: "18 JAN" ),
  Match(id: 2, homeImageUrl: "https://crests.football-data.org/524.png",
      awayImageUrl: "https://crests.football-data.org/86.png",
      currentMinute: "78", isLive: true,
      league: "UEFA Champions League", homeTeam: "Paris Saint-Germain",
      awayTeam: "Real Madrid", homeScore: 2, awayScore: 3, playTime: "13:30", playDate: "18 JAN" ),
  Match(id: 3, homeImageUrl: "https://crests.football-data.org/524.png",
      awayImageUrl: "https://crests.football-data.org/86.png",
      currentMinute: "110", isLive: true,
      league: "UEFA Champions League", homeTeam: "Paris Saint-Germain",
      awayTeam: "Real Madrid", homeScore: 2, awayScore: 3, playTime: "13:30", playDate: "18 JAN" ),
];

final scheduledMatch = [
  Match(id: 1, homeImageUrl: "https://crests.football-data.org/61.png",
      awayImageUrl: "https://crests.football-data.org/524.png",
      currentMinute: null, isLive: false,
      league: "UEFA Champions League", homeTeam: "Chelsea", awayTeam: "Paris Saint-Germain", homeScore: 5, awayScore: 5, playTime: "20:30", playDate: "20 JAN" ),
  Match(id: 2, homeImageUrl: "https://crests.football-data.org/65.png",
      awayImageUrl: "https://crests.football-data.org/86.png",
      currentMinute: null, isLive: false,
      league: "UEFA Champions League", homeTeam: "Man City",
      awayTeam: "Real Madrid", homeScore: null, awayScore: null, playTime: "13:30", playDate: "18 JAN" )
];

final table = [
  TableItem(id: 1, avatar: "https://crests.football-data.org/61.png", name: "Chelsea", point: 97, gamePlayed: 36, goalDifference: 78),
  TableItem(id: 2, avatar: "https://crests.football-data.org/86.png", name: "Real Madrid", point: 97, gamePlayed: 36, goalDifference: 78),
  TableItem(id: 3, avatar: "https://crests.football-data.org/65.png", name: "Manchester city", point: 90, gamePlayed: 36, goalDifference: 70),
  TableItem(id: 4, avatar: "https://crests.football-data.org/61.png", name: "Chelsea", point: 97, gamePlayed: 36, goalDifference: 78)
];

final newsList = [

  News(1, "Cointelegraph By Guest Authors", "The evolution of crypto exchanges — What’s next for the industry",
      "Cryptocurrency exchanges have now become significant for global businesses, and digital asset trading hubs are carrying on substantial business activities on a daily basis",
      "https://cointelegraph.com/news/the-evolution-of-crypto-exchanges-what-s-next-for-the-industry",
      "https://s3.cointelegraph.com/uploads/2020-10/4eb37e5b-d6fe-49f9-bafd-4d06a58cc980.jpg", "2 hours ago"),
  News(2, "The Investor", "Weekend reading: Triage",
      "New experimental vaccine against Virus-related comments on Monevator, plus the week's good reads…",
      "https://monevator.com/weekend-reading-triage/",
      null, "9 hours ago"),
  News(3, "Cointelegraph By Guest Authors", "The evolution of crypto exchanges — What’s next for the industry",
      "Cryptocurrency exchanges have now become significant for global businesses, and digital asset trading hubs are carrying on substantial business activities on a daily basis",
      "https://cointelegraph.com/news/the-evolution-of-crypto-exchanges-what-s-next-for-the-industry",
      "https://s3.cointelegraph.com/uploads/2020-10/4eb37e5b-d6fe-49f9-bafd-4d06a58cc980.jpg", "2 hours ago"),
];
