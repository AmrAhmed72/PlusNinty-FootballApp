import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:football/model/match.dart';
import 'package:intl/intl.dart';

class EnhancedMatchCard extends StatelessWidget {
  final Match match;
  const EnhancedMatchCard({super.key, required this.match});

  Color _getStatusColor() {
    if (match.isLive) return Colors.red.shade50;
    if (match.homeScore != null && match.awayScore != null) {
      return Colors.green.shade50;
    }
    return Colors.white; 
  }

  Widget _buildStatusBadge() {
    if (match.isLive) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        decoration: BoxDecoration(
          color: Colors.red,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.red.withOpacity(0.3),
              blurRadius: 8,
              spreadRadius: 2,
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 6),
            const Text(
              'LIVE',
              style: TextStyle(
                color: Colors.white,
                fontSize: 11,
                fontWeight: FontWeight.bold,
                letterSpacing: 1,
              ),
            ),
          ],
        ),
      );
    } else if (match.homeScore != null && match.awayScore != null) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        decoration: BoxDecoration(
          color: Colors.green,
          borderRadius: BorderRadius.circular(12),
        ),
        child: const Text(
          'FINISHED',
          style: TextStyle(
            color: Colors.white,
            fontSize: 11,
            fontWeight: FontWeight.bold,
            letterSpacing: 1,
          ),
        ),
      );
    } else {
      return const SizedBox.shrink(); 
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      elevation: match.isLive ? 8 : 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: match.isLive 
              ? Colors.red.withOpacity(0.3)
              : Colors.transparent,
          width: 2,
        ),
      ),
      color: isDark ? null : _getStatusColor(),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Header: League name and Status badge
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Row(
                    children: [
                      // League Logo
                      (match.leagueLogo != null && match.leagueLogo!.isNotEmpty)
                          ? CachedNetworkImage(
                              imageUrl: match.leagueLogo!,
                              width: 20,
                              height: 20,
                              fit: BoxFit.contain,
                              placeholder: (context, url) => Icon(
                                Icons.sports_soccer,
                                size: 16,
                                color: Colors.blue[700],
                              ),
                              errorWidget: (context, url, error) => Icon(
                                Icons.sports_soccer,
                                size: 16,
                                color: Colors.blue[700],
                              ),
                            )
                          : Icon(
                              Icons.sports_soccer,
                              size: 16,
                              color: Colors.blue[700],
                            ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          match.league ?? 'Unknown League',
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.blue[700],
                            fontWeight: FontWeight.w600,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                _buildStatusBadge(),
              ],
            ),
            
            const SizedBox(height: 16),
            
            // Teams and Score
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
                              width: 60,
                              height: 60,
                              fit: BoxFit.contain,
                              placeholder: (context, url) => 
                                  const Icon(Icons.sports_soccer, size: 60),
                              errorWidget: (context, url, error) => 
                                  const Icon(Icons.sports_soccer, size: 60),
                            )
                          : const Icon(Icons.sports_soccer, size: 60),
                      const SizedBox(height: 10),
                      Text(
                        match.homeTeam ?? 'Home',
                        style: const TextStyle(
                          fontSize: 14,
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
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    children: [
                      if (match.isLive || (match.homeScore != null && match.awayScore != null)) ...[
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              '${match.homeScore ?? 0}',
                              style: TextStyle(
                                fontSize: 32,
                                fontWeight: FontWeight.bold,
                                color: match.isLive ? Colors.red : Colors.green,
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 8),
                              child: Text(
                                '-',
                                style: TextStyle(
                                  fontSize: 32,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.grey[400],
                                ),
                              ),
                            ),
                            Text(
                              '${match.awayScore ?? 0}',
                              style: TextStyle(
                                fontSize: 32,
                                fontWeight: FontWeight.bold,
                                color: match.isLive ? Colors.red : Colors.green,
                              ),
                            ),
                          ],
                        ),
                        if (match.isLive && match.currentMinute != null) ...[
                          const SizedBox(height: 4),
                          Text(
                            match.currentMinute!,
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.red[700],
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ] else ...[
                        Icon(
                          Icons.access_time_rounded,
                          size: 28,
                          color: Colors.blue[700],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          match.playTime ?? 'TBD',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.blue[700],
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
                              width: 60,
                              height: 60,
                              fit: BoxFit.contain,
                              placeholder: (context, url) => 
                                  const Icon(Icons.sports_soccer, size: 60),
                              errorWidget: (context, url, error) => 
                                  const Icon(Icons.sports_soccer, size: 60),
                            )
                          : const Icon(Icons.sports_soccer, size: 60),
                      const SizedBox(height: 10),
                      Text(
                        match.awayTeam ?? 'Away',
                        style: const TextStyle(
                          fontSize: 14,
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
