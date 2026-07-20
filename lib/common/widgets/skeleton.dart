import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class FullScreenSkeleton extends StatelessWidget {
  const FullScreenSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // AppBar placeholder
                Row(
                  children: [
                    skeletonBox(40, 40, radius: 8),
                    const SizedBox(width: 12),
                    skeletonBox(20, 160),
                  ],
                ),

                const SizedBox(height: 24),

                // Banner / Header
                skeletonBox(180, double.infinity, radius: 16),

                const SizedBox(height: 24),

                // List items
                Expanded(
                  child: ListView.builder(
                    itemCount: 6,
                    itemBuilder: (_, __) => Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: Row(
                        children: [
                          skeletonBox(60, 60, radius: 12),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                skeletonBox(14, double.infinity),
                                const SizedBox(height: 8),
                                skeletonBox(14, 180),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
    );
  }

  Widget skeletonBox(double height, double width, {double radius = 6}) {
    return Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        color: Colors.grey,
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }
}




Widget skeletonCard(dynamic height) {
  return Shimmer.fromColors(
    baseColor: Colors.grey.shade300,
    highlightColor: Colors.grey.shade100,
    child: Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      height: height,
      decoration: BoxDecoration(
        color: Colors.grey,
        borderRadius: BorderRadius.circular(12),
      ),
    ),
  );
}
