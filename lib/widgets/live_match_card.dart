import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:football/model/match.dart';

class LiveMatchCard extends StatefulWidget {
  final Match match;
  const LiveMatchCard({super.key, required this.match});

  @override
  State<LiveMatchCard> createState() => _LiveMatchCardState();
}

class _LiveMatchCardState extends State<LiveMatchCard>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 1),
      vsync: this,
    )..repeat(reverse: true);
    _animation = Tween(begin: 0.5, end: 1.0).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Live Badge
            Row(
              children: [
                AnimatedBuilder(
                  animation: _animation,
                  builder: (context, child) {
                    return Opacity(
                      opacity: _animation.value,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Text(
                          'LIVE',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    );
                  },
                ),
                const Spacer(),
                Text(
                  widget.match.currentMinute ?? '0\'',
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.red,
                  ),
                ),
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
                      (widget.match.homeImageUrl != null && 
                       widget.match.homeImageUrl!.isNotEmpty)
                          ? CachedNetworkImage(
                              imageUrl: widget.match.homeImageUrl!,
                              width: 40,
                              height: 40,
                              placeholder: (context, url) => 
                                  const Icon(Icons.sports_soccer, size: 40),
                              errorWidget: (context, url, error) => 
                                  const Icon(Icons.sports_soccer, size: 40),
                            )
                          : const Icon(Icons.sports_soccer, size: 40),
                      const SizedBox(height: 8),
                      Text(
                        widget.match.homeTeam ?? '',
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
                
                // Score
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            '${widget.match.homeScore ?? 0}',
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const Text(
                            ' - ',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            '${widget.match.awayScore ?? 0}',
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                
                // Away Team
                Expanded(
                  child: Column(
                    children: [
                      (widget.match.awayImageUrl != null && 
                       widget.match.awayImageUrl!.isNotEmpty)
                          ? CachedNetworkImage(
                              imageUrl: widget.match.awayImageUrl!,
                              width: 40,
                              height: 40,
                              placeholder: (context, url) => 
                                  const Icon(Icons.sports_soccer, size: 40),
                              errorWidget: (context, url, error) => 
                                  const Icon(Icons.sports_soccer, size: 40),
                            )
                          : const Icon(Icons.sports_soccer, size: 40),
                      const SizedBox(height: 8),
                      Text(
                        widget.match.awayTeam ?? '',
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
            
            const SizedBox(height: 12),
            
            // League
            Text(
              widget.match.league ?? '',
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey[600],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
