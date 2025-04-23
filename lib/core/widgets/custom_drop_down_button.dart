import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../gen/colors.gen.dart';
import '../utils/constants/app_text_styles.dart';

class CustomDropDownButton<T> extends StatefulWidget {
  const CustomDropDownButton(
      {super.key, required this.label, required this.items, this.onChanged});
  final String label;
  final List<T> items;
  final void Function(T?)? onChanged;
  @override
  State<CustomDropDownButton<T>> createState() =>
      _CustomDropDownButtonState<T>();
}

class _CustomDropDownButtonState<T> extends State<CustomDropDownButton<T>> {
  bool _hasValidationError = false;
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: ColorName.surfaceContainerPrimary,
        border: Border.all(
          color: _hasValidationError
              ? ColorName.error
              : ColorName.neutral.withValues(alpha: 0),
          strokeAlign: 1,
        ),
        borderRadius: BorderRadius.circular(20.r),
      ),
      padding: EdgeInsets.symmetric(
        horizontal: 18.w,
        vertical: 8.h,
      ),
      child: DropdownButtonFormField<T>(
        hint: Text(
          widget.label,
          style: AppTextStyles.kTextTeretiary16FontW500,
        ),
        validator: (value) {
          if (value == null) {
            setState(() {
              _hasValidationError = true;
            });
          }
          return "${"this_field".tr} ${"required".tr}";
        },
        decoration: InputDecoration(border: InputBorder.none),
        items: widget.items.map<DropdownMenuItem<T>>((T value) {
          return DropdownMenuItem<T>(
            value: value,
            child: Text(value.toString()),
          );
        }).toList(),
        onChanged: widget.onChanged,
        icon: Icon(Icons.keyboard_arrow_down_rounded),
      ),
    );
  }
}
