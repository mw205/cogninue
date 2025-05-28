import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeViewSkeleton extends StatelessWidget {
  const HomeViewSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    const Color placeholderColor = Colors.grey;
    final double screenWidth = MediaQuery.of(context).size.width;

    return Column(
      children: [
        Padding(
          padding: EdgeInsets.only(top: 54.h, left: 16.w, right: 16.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Left: User Avatar and Greeting Text
              Row(
                children: [
                  Container(
                    // User Avatar placeholder
                    width: 48.w,
                    height: 48.w,
                    decoration: BoxDecoration(
                      color: placeholderColor,
                      shape: BoxShape.circle,
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: screenWidth * 0.4,
                        height: 24.h,
                        color: placeholderColor,
                      ),
                      SizedBox(height: 8.h),
                      Container(
                        width: screenWidth * 0.3,
                        height: 16.h,
                        color: placeholderColor,
                      ),
                    ],
                  ),
                ],
              ),
              Container(
                width: 32.w,
                height: 32.w,
                decoration: BoxDecoration(
                  color: placeholderColor,
                  shape: BoxShape.circle,
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 24.h), // Spacing after app bar

        // 2. Simulated "Add Child" Card
        Container(
          margin: EdgeInsets.symmetric(horizontal: 16.w),
          padding: EdgeInsets.all(20.h),
          decoration: BoxDecoration(
            color: placeholderColor.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(20.r),
          ),
          child: Column(
            children: [
              Row(
                children: [
                  Container(
                    // Child icon placeholder
                    width: 52.w,
                    height: 52.w,
                    color: placeholderColor,
                  ),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          // "To begin your journey..." text line 1
                          width: double.infinity,
                          height: 16.h,
                          color: placeholderColor,
                        ),
                        SizedBox(height: 4.h),
                        Container(
                          // "...add your first child..." text line 2
                          width: screenWidth * 0.6,
                          height: 16.h,
                          color: placeholderColor,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16.h),
              Container(
                // "Add your first child" button placeholder
                width: double.infinity,
                height: 50.h,
                decoration: BoxDecoration(
                  color: placeholderColor,
                  borderRadius: BorderRadius.circular(21.r),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 24.h), // Spacing before children section

        // 3. Simulated "Children" Section Title
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Align(
            alignment: AlignmentDirectional.centerStart,
            child: Container(
              // "Children" title placeholder
              width: screenWidth * 0.3,
              height: 20.h,
              color: placeholderColor,
            ),
          ),
        ),
        SizedBox(height: 16.h),

        Expanded(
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
        ),
      ],
    );
  }
}
