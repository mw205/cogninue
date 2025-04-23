import 'package:cogninue/core/widgets/custom_textfield.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class AddNewAddressForm extends StatelessWidget {
  const AddNewAddressForm({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Form(
      key: GlobalKey(),
      child: Column(
        spacing: 16.h,
        children: [
          CustomTextFormField(label: "full_name".tr),
          CustomTextFormField(label: "street_address".tr),
          CustomTextFormField(label: "state".tr),
          CustomTextFormField(label: "city".tr),
          CustomTextFormField(
            label: "postal_code".tr,
            obscureText: true,
          ),
        ],
      ),
    );
  }
}
