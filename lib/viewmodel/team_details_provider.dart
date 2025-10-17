import 'package:football/data/model/team_details_response.dart';
import 'package:football/domain/repository/football_repository.dart';
import 'package:football/viewmodel/base_viewmodel.dart';

class TeamDetailsProvider extends BaseViewModel {
  final FootballRepository footballRepository;

  TeamDetailsProvider(this.footballRepository);

  TeamDetailsResponse? _teamDetails;
  TeamDetailsResponse? get teamDetails => _teamDetails;

  List<Player> _players = <Player>[];
  List<Player> get players => _players;

  List<Player> _goalkeepers = <Player>[];
  List<Player> get goalkeepers => _goalkeepers;

  List<Player> _defenders = <Player>[];
  List<Player> get defenders => _defenders;

  List<Player> _midfielders = <Player>[];
  List<Player> get midfielders => _midfielders;

  List<Player> _forwards = <Player>[];
  List<Player> get forwards => _forwards;

  void fetchTeamDetails(int teamId) async {
    print('🏟️ Fetching team details for team $teamId...');
    setViewState(ViewState.loading);

    final result = await footballRepository.fetchTeamDetails(teamId);
    result.fold(
      (l) => setError(l),
      (r) {
        if (r is TeamDetailsResponse) {
          _teamDetails = r;
          _organizePlayers(r.squad ?? []);
        }
        notifyListeners();
      },
    );
    setViewState(ViewState.loaded);
  }

  void _organizePlayers(List<Player> squad) {
    _players = squad;
    _goalkeepers = squad.where((p) => p.position == 'Goalkeeper').toList();
    _defenders = squad.where((p) => p.position == 'Defence').toList();
    _midfielders = squad.where((p) => p.position == 'Midfield').toList();
    _forwards = squad.where((p) => p.position == 'Offence').toList();

    // Sort by shirt number
    _goalkeepers.sort((a, b) => (a.shirtNumber ?? 99).compareTo(b.shirtNumber ?? 99));
    _defenders.sort((a, b) => (a.shirtNumber ?? 99).compareTo(b.shirtNumber ?? 99));
    _midfielders.sort((a, b) => (a.shirtNumber ?? 99).compareTo(b.shirtNumber ?? 99));
    _forwards.sort((a, b) => (a.shirtNumber ?? 99).compareTo(b.shirtNumber ?? 99));
  }

  String getPositionDisplayName(String? position) {
    switch (position) {
      case 'Goalkeeper':
        return 'GK';
      case 'Defence':
        return 'DEF';
      case 'Midfield':
        return 'MID';
      case 'Offence':
        return 'FWD';
      default:
        return position ?? 'N/A';
    }
  }

  String getPlayerAge(String? dateOfBirth) {
    if (dateOfBirth == null) return 'N/A';
    try {
      final birthDate = DateTime.parse(dateOfBirth);
      final now = DateTime.now();
      final age = now.year - birthDate.year;
      return '$age years';
    } catch (e) {
      return 'N/A';
    }
  }
}
