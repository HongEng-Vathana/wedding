import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:wedding/core/theme/app_palette.dart';

class HomeShimmer extends StatelessWidget {
  const HomeShimmer({super.key, this.count = 6});
  final int count;

  @override
  Widget build(BuildContext context) {
    final p = context.c;
    return Shimmer.fromColors(
      baseColor: p.surfaceAlt,
      highlightColor: p.surface,
      child: ListView.separated(
        physics: const NeverScrollableScrollPhysics(),
        itemCount: count,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (_, __) => Container(
          height: 110,
          decoration: BoxDecoration(
            color: p.surfaceAlt,
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }
}
