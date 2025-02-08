import 'package:cogninue/core/utils/constants/app_text_styles.dart';
import 'package:cogninue/gen/colors.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OtpTextFormField extends StatefulWidget {
  const OtpTextFormField(
      {super.key, required this.focusNode, required this.controller});

  final FocusNode focusNode;
  final TextEditingController controller;

  @override
  State<OtpTextFormField> createState() => _OtpTextFormFieldState();
}

class _OtpTextFormFieldState extends State<OtpTextFormField> {
  bool _hasError = false;
  InputBorder buildBorder({Color? color}) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(6.r),
      borderSide: BorderSide(
        color: color ?? Colors.grey.shade200,
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    widget.focusNode.addListener(() {
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 52.h,
      height: 64.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20.r),
        color: !_hasError
            ? ColorName.surfaceContainerPrimary
            : ColorName.errorContainer,
      ),
      child: Center(
        child: TextFormField(
          validator: (value) {
            if (value == null || value.isEmpty) {
              setState(() {
                _hasError = true;
              });
              return '';
            } else {
              setState(() {
                _hasError = false;
              });
            }
            return null;
          },
          readOnly: false,
          controller: widget.controller,
          focusNode: widget.focusNode,
          keyboardType: TextInputType.number,
          onFieldSubmitted: (_) {
            widget.focusNode.unfocus(); // Unfocus the current field
          },
          onTap: () {
            if (widget.controller.text.isNotEmpty) {
              widget.controller.selection = TextSelection.fromPosition(
                TextPosition(offset: widget.controller.text.length),
              );
            }
            setState(() {}); // Rebuild to update focus state
          },
          onEditingComplete: () {
            setState(() {}); // Ensure the border gets updated after editing
          },
          onSaved: (_) {
            setState(() {});
          },
          style: AppTextStyles.kTextTeretiary16FontW500,
          cursorColor: ColorName.primary,
          decoration: InputDecoration(
            hintStyle: AppTextStyles.kTextTeretiary16FontW500,
            errorStyle: TextStyle(fontSize: 0),
            border: InputBorder.none,
          ),
          textAlign: TextAlign.center,
          inputFormatters: [
            LengthLimitingTextInputFormatter(1), // Limit to 1 character
            FilteringTextInputFormatter.digitsOnly,
          ],
          onChanged: (value) {
            if (value.isNotEmpty) {
              widget.focusNode.nextFocus();
            } else if (value.isEmpty && widget.controller.text.isEmpty) {
              widget.focusNode.previousFocus(); // Move to the previous field
            }
          },
        ),
      ),
    );
  }
}
