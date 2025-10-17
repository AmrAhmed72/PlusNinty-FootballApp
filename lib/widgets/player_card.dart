import 'package:flutter/material.dart';
import 'package:football/data/model/team_details_response.dart';

class PlayerCard extends StatelessWidget {
  final Player player;
  final String Function(String?) getPositionDisplayName;
  final String Function(String?) getPlayerAge;

  const PlayerCard({
    super.key,
    required this.player,
    required this.getPositionDisplayName,
    required this.getPlayerAge,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: _getPositionColor(player.position),
          child: Text(
            '${player.shirtNumber ?? 0}',
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        title: Text(
          player.name ?? 'Unknown Player',
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: _getPositionColor(player.position).withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    getPositionDisplayName(player.position),
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: _getPositionColor(player.position),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                if (player.nationality != null) ...[
                  Icon(
                    Icons.flag,
                    size: 16,
                    color: Colors.grey[600],
                  ),
                  const SizedBox(width: 4),
                  Text(
                    player.nationality!,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ],
            ),
            const SizedBox(height: 4),
            Text(
              'Age: ${getPlayerAge(player.dateOfBirth)}',
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey[600],
              ),
            ),
          ],
        ),
        trailing: Icon(
          Icons.person,
          color: Colors.grey[400],
        ),
      ),
    );
  }

  Color _getPositionColor(String? position) {
    switch (position) {
      case 'Goalkeeper':
        return Colors.orange;
      case 'Defence':
        return Colors.blue;
      case 'Midfield':
        return Colors.green;
      case 'Offence':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }
}
