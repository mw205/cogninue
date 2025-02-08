import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'custom_step.dart';

class CustomStepper extends StatelessWidget {
  const CustomStepper(
      {super.key, required this.activeSteps, required this.steps});
  final int activeSteps;
  final int steps;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 220.w,
      height: 10.h,
      child: Row(
        children: List.generate(
          steps,
          (index) {
            log(index);
            return Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 4.w),
                child: CustomStep(isActive: index < activeSteps),
              ),
            );
          },
        ).toList(),
      ),
    );
  }
}
