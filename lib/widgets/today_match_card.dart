import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:football/model/match.dart';

class TodayMatchCard extends StatelessWidget {
  final Match match;
  const TodayMatchCard({super.key, required this.match});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            // League name
            Text(
              match.league ?? '',
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey[600],
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 8),
            
            // Teams and Score/Time
            Row(
              children: [
                // Home Team
                Expanded(
                  child: Column(
                    children: [
                      (match.homeImageUrl != null && 
                       match.homeImageUrl!.isNotEmpty)
                          ? CachedNetworkImage(
                              imageUrl: match.homeImageUrl!,
                              width: 32,
                              height: 32,
                              placeholder: (context, url) => 
                                  const Icon(Icons.sports_soccer, size: 32),
                              errorWidget: (context, url, error) => 
                                  const Icon(Icons.sports_soccer, size: 32),
                            )
                          : const Icon(Icons.sports_soccer, size: 32),
                      const SizedBox(height: 6),
                      Text(
                        match.homeTeam ?? '',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                
                // Score or Time
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    children: [
                      if (match.isLive) ...[
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: Colors.red,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Text(
                            'LIVE',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              '${match.homeScore ?? 0}',
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const Text(
                              ' - ',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              '${match.awayScore ?? 0}',
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        Text(
                          match.currentMinute ?? '',
                          style: TextStyle(
                            fontSize: 10,
                            color: Colors.grey[600],
                          ),
                        ),
                      ] else if (!match.isLive && (match.homeScore != null && match.awayScore != null)) ...[
                        Text(
                          'FT',
                          style: TextStyle(
                            fontSize: 10,
                            color: Colors.grey[600],
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              '${match.homeScore ?? 0}',
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const Text(
                              ' - ',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              '${match.awayScore ?? 0}',
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ] else ...[
                        Icon(
                          Icons.access_time,
                          size: 16,
                          color: Colors.grey[600],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          match.playTime ?? '',
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                
                // Away Team
                Expanded(
                  child: Column(
                    children: [
                      (match.awayImageUrl != null && 
                       match.awayImageUrl!.isNotEmpty)
                          ? CachedNetworkImage(
                              imageUrl: match.awayImageUrl!,
                              width: 32,
                              height: 32,
                              placeholder: (context, url) => 
                                  const Icon(Icons.sports_soccer, size: 32),
                              errorWidget: (context, url, error) => 
                                  const Icon(Icons.sports_soccer, size: 32),
                            )
                          : const Icon(Icons.sports_soccer, size: 32),
                      const SizedBox(height: 6),
                      Text(
                        match.awayTeam ?? '',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
