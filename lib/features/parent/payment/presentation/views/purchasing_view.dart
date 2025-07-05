import 'package:cogninue/features/parent/payment/presentation/views/widgets/purchasing_view_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../../core/utils/constants/app_text_styles.dart';
import '../../../../../core/widgets/custom_back_button.dart';

class PurchasingView extends StatelessWidget {
  const PurchasingView({super.key});
  static String id = '/purchasing_view';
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
          "payment_methods".tr,
          style: AppTextStyles.kBlack16FontW600,
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(
              Icons.add,
              color: Colors.black,
            ),
          ),
        ],
      ),
      body: PurchasingViewBody(),
    );
  }
}
