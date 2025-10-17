import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class ShimmerLoading extends StatelessWidget {
  final double width;
  final double height;
  final double borderRadius;

  const ShimmerLoading({
    Key? key,
    required this.width,
    required this.height,
    this.borderRadius = 8.0,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Shimmer.fromColors(
      baseColor: isDark ? Colors.grey[800]! : Colors.grey[300]!,
      highlightColor: isDark ? Colors.grey[700]! : Colors.grey[100]!,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(borderRadius),
        ),
      ),
    );
  }
}

class MatchCardShimmer extends StatelessWidget {
  const MatchCardShimmer({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            ShimmerLoading(width: 100, height: 12),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: Column(
                    children: [
                      ShimmerLoading(width: 40, height: 40, borderRadius: 20),
                      const SizedBox(height: 8),
                      ShimmerLoading(width: 80, height: 12),
                    ],
                  ),
                ),
                ShimmerLoading(width: 60, height: 30),
                Expanded(
                  child: Column(
                    children: [
                      ShimmerLoading(width: 40, height: 40, borderRadius: 20),
                      const SizedBox(height: 8),
                      ShimmerLoading(width: 80, height: 12),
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

class TeamItemShimmer extends StatelessWidget {
  const TeamItemShimmer({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: ShimmerLoading(width: 50, height: 50, borderRadius: 25),
      title: ShimmerLoading(width: double.infinity, height: 16),
      subtitle: Padding(
        padding: const EdgeInsets.only(top: 8),
        child: ShimmerLoading(width: 100, height: 12),
      ),
      trailing: ShimmerLoading(width: 40, height: 40, borderRadius: 20),
    );
  }
}

class ScorerItemShimmer extends StatelessWidget {
  const ScorerItemShimmer({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: ListTile(
        leading: ShimmerLoading(width: 40, height: 40, borderRadius: 20),
        title: ShimmerLoading(width: double.infinity, height: 16),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 8),
          child: ShimmerLoading(width: 150, height: 12),
        ),
      ),
    );
  }
}
