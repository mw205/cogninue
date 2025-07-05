import 'package:cogninue/features/parent/payment/data/payment_method_entity.dart';
import 'package:cogninue/gen/assets.gen.dart';
import 'package:cogninue/gen/colors.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../../../../core/utils/constants/app_text_styles.dart';
import '../../../../../core/widgets/custom_back_button.dart';

class ChoosePaymentMethodView extends StatelessWidget {
  const ChoosePaymentMethodView({super.key});
  static String id = "/choose_payment_method_view";
  @override
  Widget build(BuildContext context) {
    List<PaymentMethodEntity> paymentMethods = [
      PaymentMethodEntity(
        id: "1",
        name: "Visa",
        icon: Assets.images.visa.svg(),
      ),
      PaymentMethodEntity(
        id: "2",
        name: "MasterCard",
        icon: Assets.images.mastercard.svg(),
      ),
      PaymentMethodEntity(
        id: '3',
        name: "PayPal",
        icon: Assets.images.paypal.svg(),
      ),
    ];
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        leading: Padding(
          padding: EdgeInsets.all(12.h),
          child: CustomBackButton(),
        ),
        title: Text(
          "payment_methods".tr,
          style: AppTextStyles.kBlack16FontW600,
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(
              Icons.add_rounded,
              color: Colors.black,
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Gap(42.h),
          Expanded(
            child: ListView.separated(
              itemBuilder: (context, index) {
                PaymentMethodEntity method = paymentMethods[index];
                return Padding(
                  padding: EdgeInsets.symmetric(vertical: 16.h),
                  child: ListTile(
                    leading: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 4.w,
                        vertical: 17.h,
                      ),
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: ColorName.dividerLight.withValues(alpha: 0.6),
                        ),
                        borderRadius: BorderRadius.circular(4.r),
                      ),
                      child: SizedBox(
                        width: 40.w,
                        height: 40.w,
                        child: method.icon,
                      ),
                    ),
                    title: Text(
                      method.name,
                      style: AppTextStyles.kBlack20FontW200,
                    ),
                    trailing: Icon(
                      Icons.arrow_forward_ios_rounded,
                      size: 20.h,
                    ),
                  ),
                );
              },
              itemCount: paymentMethods.length,
              separatorBuilder: (context, index) {
                return Divider(
                  color: ColorName.dividerLight.withValues(alpha: 0.6),
                  endIndent: 20.w,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
