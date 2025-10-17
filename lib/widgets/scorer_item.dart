import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:football/data/model/scorers_response.dart';

class ScorerItem extends StatelessWidget {
  final Scorer scorer;
  const ScorerItem({super.key, required this.scorer});

  @override
  Widget build(BuildContext context) {
    final team = scorer.team;
    final player = scorer.player;
    return ListTile(
      leading: (team?.crest != null && team!.crest!.isNotEmpty)
          ? ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: CachedNetworkImage(
                imageUrl: team.crest!,
                width: 36,
                height: 36,
                fit: BoxFit.cover,
                placeholder: (c, _) => const SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
                errorWidget: (c, _, __) => const Icon(Icons.sports_soccer),
              ),
            )
          : const Icon(Icons.sports_soccer),
      title: Text(player?.name ?? player?.firstName ?? 'Unknown'),
      subtitle: Text(team?.name ?? ''),
      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text('Goals: ${scorer.goals ?? 0}', style: const TextStyle(fontWeight: FontWeight.bold)),
          if (scorer.assists != null) Text('Assists: ${scorer.assists}')
        ],
      ),
    );
  }
}
