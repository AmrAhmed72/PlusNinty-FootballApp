import 'package:flutter/material.dart';
import 'package:football/model/league.dart';
import 'package:football/viewmodel/provider.dart';
import 'package:football/widgets/scorer_item.dart';
import 'package:provider/provider.dart';

class ScorersScreen extends StatefulWidget {
  final League league;
  const ScorersScreen(this.league, {super.key});

  @override
  State<ScorersScreen> createState() => _ScorersScreenState();
}

class _ScorersScreenState extends State<ScorersScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() =>
        Provider.of<FootballProvider>(context, listen: false)
            .fetchScorers(widget.league.id));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.league.name ?? 'Top Scorers'),
      ),
      body: Consumer<FootballProvider>(
        builder: (context, provider, _) {
          final list = provider.scorers;
          if (list.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }
          return ListView.separated(
            itemBuilder: (c, i) => ScorerItem(scorer: list[i]),
            separatorBuilder: (c, i) => const Divider(height: 1),
            itemCount: list.length,
          );
        },
      ),
    );
  }
}
