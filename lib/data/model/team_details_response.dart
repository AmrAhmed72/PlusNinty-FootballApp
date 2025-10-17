class TeamDetailsResponse {
  int? id;
  String? name;
  String? shortName;
  String? tla;
  String? crest;
  String? address;
  String? website;
  int? founded;
  String? clubColors;
  String? venue;
  Coach? coach;
  List<Player>? squad;
  List<Competition>? runningCompetitions;

  TeamDetailsResponse({
    this.id,
    this.name,
    this.shortName,
    this.tla,
    this.crest,
    this.address,
    this.website,
    this.founded,
    this.clubColors,
    this.venue,
    this.coach,
    this.squad,
    this.runningCompetitions,
  });

  TeamDetailsResponse.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    shortName = json['shortName'];
    tla = json['tla'];
    crest = json['crest'];
    address = json['address'];
    website = json['website'];
    founded = json['founded'];
    clubColors = json['clubColors'];
    venue = json['venue'];
    coach = json['coach'] != null ? Coach.fromJson(json['coach']) : null;
    if (json['squad'] != null) {
      squad = <Player>[];
      json['squad'].forEach((v) {
        squad!.add(Player.fromJson(v));
      });
    }
    if (json['runningCompetitions'] != null) {
      runningCompetitions = <Competition>[];
      json['runningCompetitions'].forEach((v) {
        runningCompetitions!.add(Competition.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['shortName'] = shortName;
    data['tla'] = tla;
    data['crest'] = crest;
    data['address'] = address;
    data['website'] = website;
    data['founded'] = founded;
    data['clubColors'] = clubColors;
    data['venue'] = venue;
    if (coach != null) {
      data['coach'] = coach!.toJson();
    }
    if (squad != null) {
      data['squad'] = squad!.map((v) => v.toJson()).toList();
    }
    if (runningCompetitions != null) {
      data['runningCompetitions'] = runningCompetitions!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Coach {
  int? id;
  String? firstName;
  String? lastName;
  String? name;
  String? dateOfBirth;
  String? nationality;
  Contract? contract;

  Coach({
    this.id,
    this.firstName,
    this.lastName,
    this.name,
    this.dateOfBirth,
    this.nationality,
    this.contract,
  });

  Coach.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    firstName = json['firstName'];
    lastName = json['lastName'];
    name = json['name'];
    dateOfBirth = json['dateOfBirth'];
    nationality = json['nationality'];
    contract = json['contract'] != null ? Contract.fromJson(json['contract']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['firstName'] = firstName;
    data['lastName'] = lastName;
    data['name'] = name;
    data['dateOfBirth'] = dateOfBirth;
    data['nationality'] = nationality;
    if (contract != null) {
      data['contract'] = contract!.toJson();
    }
    return data;
  }
}

class Player {
  int? id;
  String? name;
  String? position;
  String? dateOfBirth;
  String? nationality;
  int? shirtNumber;

  Player({
    this.id,
    this.name,
    this.position,
    this.dateOfBirth,
    this.nationality,
    this.shirtNumber,
  });

  Player.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    position = json['position'];
    dateOfBirth = json['dateOfBirth'];
    nationality = json['nationality'];
    shirtNumber = json['shirtNumber'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['position'] = position;
    data['dateOfBirth'] = dateOfBirth;
    data['nationality'] = nationality;
    data['shirtNumber'] = shirtNumber;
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

class Contract {
  String? start;
  String? until;

  Contract({this.start, this.until});

  Contract.fromJson(Map<String, dynamic> json) {
    start = json['start'];
    until = json['until'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['start'] = start;
    data['until'] = until;
    return data;
  }
}
