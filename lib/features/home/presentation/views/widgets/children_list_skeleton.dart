import 'package:cogninue/core/utils/app_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ChildrenListSkeleton extends StatelessWidget {
  const ChildrenListSkeleton({
    super.key,
    required this.placeholderColor,
  });

  final Color placeholderColor;

  @override
  Widget build(BuildContext context) {
    double screenWidth = AppScreenUtils.w;
    return Expanded(
      child: ListView.builder(
        physics: NeverScrollableScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        itemCount: 1, // Show a few skeleton cards
        itemBuilder: (context, index) {
          return Padding(
            padding: EdgeInsets.only(bottom: 16.h),
            child: Container(
              padding: EdgeInsets.all(16.w),
              decoration: BoxDecoration(
                color: placeholderColor.withValues(
                    alpha: 0.1), // Lighter background for card
                borderRadius: BorderRadius.circular(16.r),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    // Child Image placeholder
                    width: double.infinity,
                    height: 180.h,
                    decoration: BoxDecoration(
                      color: placeholderColor,
                      borderRadius: BorderRadius.circular(16.r),
                    ),
                  ),
                  SizedBox(height: 12.h),
                  Row(
                    // Name and Age placeholders
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                          width: screenWidth * 0.3,
                          height: 20.h,
                          color: placeholderColor),
                      Container(
                          width: screenWidth * 0.15,
                          height: 16.h,
                          color: placeholderColor),
                    ],
                  ),
                  SizedBox(height: 8.h),
                  Row(
                    // Current Status and Mood placeholders
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                          width: screenWidth * 0.25,
                          height: 16.h,
                          color: placeholderColor),
                      Container(
                          width: screenWidth * 0.15,
                          height: 16.h,
                          color: placeholderColor),
                    ],
                  ),
                  SizedBox(height: 20.h),
                  Container(
                    // Line Chart placeholder
                    width: double.infinity,
                    height: 60.h,
                    color: placeholderColor,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
