import 'package:cogninue/core/utils/constants/app_text_styles.dart';
import 'package:cogninue/core/widgets/custom_button.dart';
import 'package:cogninue/core/widgets/custom_drop_down_button.dart';
import 'package:cogninue/core/widgets/custom_textfield.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class PurchasingViewBody extends StatelessWidget {
  const PurchasingViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Column(
                spacing: 17.h,
                children: [
                  Gap(40),
                  CustomTextFormField(label: "name_on_card".tr),
                  CustomTextFormField(label: "card_number".tr),
                  Row(
                    spacing: 30.w,
                    children: [
                      Expanded(
                        child: CustomDropDownButton<int>(
                          label: "month".tr,
                          onChanged: (value) {},
                          items: List.generate(
                            12,
                            (index) => index + 1,
                          ),
                        ),
                      ),
                      Expanded(
                        child: CustomTextFormField(
                          label: "year".tr,
                          keyboardType: TextInputType.number,
                          formatters: [
                            FilteringTextInputFormatter.digitsOnly,
                            LengthLimitingTextInputFormatter(4),
                          ],
                        ),
                      )
                    ],
                  ),
                  Row(
                    spacing: 30.w,
                    children: [
                      Expanded(child: CustomTextFormField(label: "CVC")),
                      Expanded(
                        child: Text(
                          '3 or 4 digits usually found on the signature strip',
                          style: AppTextStyles.kBlack11FontW400,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(
            vertical: 20.h,
            horizontal: 16.w,
          ),
          child: CustomButton(
            onTap: () {},
            title: "purchase".tr,
            height: 60.h,
            borderRadius: 21.r,
          ),
        )
      ],
    );
  }
}
