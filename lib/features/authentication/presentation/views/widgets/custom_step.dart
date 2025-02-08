import 'package:cogninue/gen/colors.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomStep extends StatelessWidget {
  const CustomStep({
    super.key,
    required this.isActive,
  });

  final bool isActive;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 4.h,
      decoration: BoxDecoration(
        color: isActive
            ? ColorName.primary
            : ColorName.primary.withValues(alpha: 0.3),
        borderRadius: BorderRadius.circular(100.r),
      ),
    );
  }
}
