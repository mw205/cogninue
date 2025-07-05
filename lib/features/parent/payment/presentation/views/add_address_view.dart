import 'package:cogninue/core/utils/constants/app_text_styles.dart';
import 'package:cogninue/core/widgets/custom_back_button.dart';
import 'package:cogninue/core/widgets/custom_button.dart';
import 'package:cogninue/features/parent/payment/presentation/views/widgets/add_new_address_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class AddPaymentAddressView extends StatelessWidget {
  const AddPaymentAddressView({super.key});
  static String id = "/add_payment_address";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        leading: Padding(
          padding: EdgeInsets.all(12.h),
          child: CustomBackButton(),
        ),
        title: Text(
          "add_new_payment_address".tr,
          style: AppTextStyles.kBlack16FontW600,
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Gap(38.h),
              AddNewAddressForm(),
              Gap(50.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(
                    onPressed: () {},
                    child: Text(
                      "cancel".tr,
                      style: AppTextStyles.kRed16FontW600,
                    ),
                  ),
                  CustomButton(
                    width: 150.w,
                    onTap: () {},
                    title: "save".tr,
                    borderRadius: 21.r,
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
