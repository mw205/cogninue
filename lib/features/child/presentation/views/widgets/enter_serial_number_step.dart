import 'package:cogninue/core/utils/constants/app_text_styles.dart';
import 'package:cogninue/core/widgets/custom_button.dart';
import 'package:cogninue/core/widgets/custom_textfield.dart';
import 'package:cogninue/features/authentication/presentation/views/scanner_view.dart';
import 'package:cogninue/gen/assets.gen.dart';
import 'package:cogninue/gen/colors.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class EnterSerialNumberStep extends StatefulWidget {
  const EnterSerialNumberStep(
      {super.key, required this.serialNumberController});
  final TextEditingController serialNumberController;
  @override
  State<EnterSerialNumberStep> createState() => _EnterSerialNumberStepState();
}

class _EnterSerialNumberStepState extends State<EnterSerialNumberStep> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            children: [
              CustomTextFormField(
                label: "serial_number".tr,
                textEditingController: widget.serialNumberController,
              ),
              Gap(16.h),
            ],
          ),
        ),
        Padding(
          padding: EdgeInsets.only(
            right: 16.h,
            left: 16.h,
          ),
          child: CustomButton(
            borderRadius: 21.r,
            color: ColorName.surfaceContainerQuanternary,
            onTap: () {
              Get.toNamed(ScannerView.id);
            },
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 18.5.h),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Assets.images.qrScanner.svg(),
                  Gap(8.w),
                  Text(
                    "scan_qr_code".tr,
                    style: AppTextStyles.kBlack16FontW600,
                  ),
                ],
              ),
            ),
          ),
        ),
        // Padding(
        //   padding: EdgeInsets.all(16.h),
        //   child: CustomButton(
        //     enabeled: true,
        //     borderRadius: 21.r,
        //     title: "continue".tr,
        //     onTap: () {
        //       widget.increaseStep();
        //     },
        //   ),
        // ),
      ],
    );
  }
}
