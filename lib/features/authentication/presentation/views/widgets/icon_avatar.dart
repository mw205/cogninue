import 'package:cogninue/gen/colors.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class IconAvatar extends StatelessWidget {
  const IconAvatar({
    super.key,
    required this.child,
  });
  final Widget child;
  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      backgroundColor: ColorName.primary95,
      radius: 25.r,
      child: child,
    );
  }
}
