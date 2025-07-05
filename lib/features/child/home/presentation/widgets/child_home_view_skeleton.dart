import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

class ChildHomeViewSkeleton extends StatelessWidget {
  const ChildHomeViewSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    final Color placeholderColor = Colors.grey.shade300;
    final Color baseColor = Colors.grey.shade300;
    final Color highlightColor = Colors.grey.shade100;

    return Shimmer.fromColors(
      baseColor: baseColor,
      highlightColor: highlightColor,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // App Bar Skeleton
            SizedBox(height: 40.h), // Approximate status bar height
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  // Back button placeholder
                  width: 32.w,
                  height: 32.h,
                  decoration: BoxDecoration(
                    color: placeholderColor,
                    shape: BoxShape.circle,
                  ),
                ),
                Container(
                  // Title placeholder ("Hi, Ali")
                  width: 100.w,
                  height: 28.h,
                  color: placeholderColor,
                ),
                Container(
                  // Avatar placeholder
                  width: 48.w,
                  height: 48.h,
                  decoration: BoxDecoration(
                    color: placeholderColor,
                    shape: BoxShape.circle,
                  ),
                ),
              ],
            ),
            SizedBox(height: 40.h),

            // Percentage and Donut Chart Skeleton
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  // "69%" placeholder
                  width: 150.w,
                  height: 70.h,
                  color: placeholderColor,
                ),
                Container(
                  // Donut chart placeholder
                  width: 60.w,
                  height: 60.h,
                  decoration: BoxDecoration(
                    color: placeholderColor,
                    shape: BoxShape.circle,
                  ),
                ),
              ],
            ),
            SizedBox(height: 30.h),

            // Info Tiles Skeleton
            _buildInfoTileSkeleton(placeholderColor,
                labelWidth: 80.w, valueWidth: 120.w),
            SizedBox(height: 18.h),
            _buildInfoTileSkeleton(placeholderColor,
                labelWidth: 100.w, valueWidth: 150.w),
            SizedBox(height: 18.h),
            _buildInfoTileSkeleton(placeholderColor,
                labelWidth: 90.w, valueWidth: 100.w),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoTileSkeleton(Color placeholderColor,
      {required double labelWidth, required double valueWidth}) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
      decoration: BoxDecoration(
          color: Colors.white, // Simulate card background
          borderRadius: BorderRadius.circular(20.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 5,
              offset: Offset(0, 2),
            )
          ]),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            // Label placeholder (e.g., "name")
            width: labelWidth,
            height: 20.h,
            color: placeholderColor,
          ),
          Container(
            // Value placeholder (e.g., "Ali")
            width: valueWidth,
            height: 20.h,
            color: placeholderColor,
          ),
        ],
      ),
    );
  }
}
