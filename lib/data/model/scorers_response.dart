class ScorersResponse {
  Competition? competition;
  Season? season;
  List<Scorer>? scorers;

  ScorersResponse({this.competition, this.season, this.scorers});

  ScorersResponse.fromJson(Map<String, dynamic> json) {
    competition = json['competition'] != null
        ? Competition.fromJson(json['competition'])
        : null;
    season = json['season'] != null ? Season.fromJson(json['season']) : null;
    if (json['scorers'] != null) {
      scorers = <Scorer>[];
      json['scorers'].forEach((v) {
        scorers!.add(Scorer.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (competition != null) {
      data['competition'] = competition!.toJson();
    }
    if (season != null) {
      data['season'] = season!.toJson();
    }
    if (scorers != null) {
      data['scorers'] = scorers!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Competition {
  int? id;
  String? name;
  String? code;
  String? type;
  String? emblem;

  Competition({this.id, this.name, this.code, this.type, this.emblem});

  Competition.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    code = json['code'];
    type = json['type'];
    emblem = json['emblem'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['code'] = code;
    data['type'] = type;
    data['emblem'] = emblem;
    return data;
  }
}

class Season {
  int? id;
  String? startDate;
  String? endDate;
  int? currentMatchday;

  Season({this.id, this.startDate, this.endDate, this.currentMatchday});

  Season.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    startDate = json['startDate'];
    endDate = json['endDate'];
    currentMatchday = json['currentMatchday'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['startDate'] = startDate;
    data['endDate'] = endDate;
    data['currentMatchday'] = currentMatchday;
    return data;
  }
}

class Scorer {
  Player? player;
  Team? team;
  int? goals;
  int? assists;
  int? penalties;

  Scorer({this.player, this.team, this.goals, this.assists, this.penalties});

  Scorer.fromJson(Map<String, dynamic> json) {
    player = json['player'] != null ? Player.fromJson(json['player']) : null;
    team = json['team'] != null ? Team.fromJson(json['team']) : null;
    goals = json['goals'];
    assists = json['assists'];
    penalties = json['penalties'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (player != null) {
      data['player'] = player!.toJson();
    }
    if (team != null) {
      data['team'] = team!.toJson();
    }
    data['goals'] = goals;
    data['assists'] = assists;
    data['penalties'] = penalties;
    return data;
  }
}

class Player {
  int? id;
  String? name;
  String? firstName;
  String? lastName;
  String? dateOfBirth;
  String? nationality;
  String? position;
  String? shirtNumber;

  Player({
    this.id,
    this.name,
    this.firstName,
    this.lastName,
    this.dateOfBirth,
    this.nationality,
    this.position,
    this.shirtNumber,
  });

  Player.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    firstName = json['firstName'];
    lastName = json['lastName'];
    dateOfBirth = json['dateOfBirth'];
    nationality = json['nationality'];
    position = json['position'];
    shirtNumber = json['shirtNumber']?.toString();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['firstName'] = firstName;
    data['lastName'] = lastName;
    data['dateOfBirth'] = dateOfBirth;
    data['nationality'] = nationality;
    data['position'] = position;
    data['shirtNumber'] = shirtNumber;
    return data;
  }
}

class Team {
  int? id;
  String? name;
  String? shortName;
  String? tla;
  String? crest;

  Team({this.id, this.name, this.shortName, this.tla, this.crest});

  Team.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    shortName = json['shortName'];
    tla = json['tla'];
    crest = json['crest'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['shortName'] = shortName;
    data['tla'] = tla;
    data['crest'] = crest;
    return data;
  }
}
