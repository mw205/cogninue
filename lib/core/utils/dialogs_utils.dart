import 'dart:io';

import 'package:cogninue/core/utils/app_utils.dart';
import 'package:cogninue/core/utils/constants/app_text_styles.dart';
import 'package:cropperx/cropperx.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';

class DialogsUtils {
  DialogsUtils._();
  static Future<void> openCropperDialog({
    required File image,
    required GlobalKey cropperKey,
    required void Function(File)? onSetPhoto,
  }) async {
    Get.generalDialog(
      pageBuilder: (context, animation, secondaryAnimation) {
        return AlertDialog(
          title: Text(
            "crop_your_photo".tr,
            style: AppTextStyles.kBlack16FontW600,
          ),
          content: SizedBox(
            width: AppScreenUtils.w,
            height: AppScreenUtils.h * 0.4,
            child: Cropper(
              aspectRatio: 1,
              overlayType: OverlayType.circle,
              cropperKey: cropperKey,
              image: Image.file(image),
            ),
          ),
          actions: [
            TextButton(
              child: Text(
                "cancel".tr,
                style: AppTextStyles.kRed12FontW400,
              ),
              onPressed: () => Get.back(),
            ),
            TextButton(
              onPressed: () async {
                var imagebytes = await Cropper.crop(cropperKey: cropperKey);
                late File image;
                if (imagebytes != null) {
                  Directory tempDir = await getTemporaryDirectory();
                  String path = tempDir.path;
                  String fileName = "$path/${DateTime.timestamp()}.jpg";
                  image = await File(fileName).writeAsBytes(imagebytes);
                  onSetPhoto!(image);
                  Get.back();
                }
              },
              child: Text(
                "set".tr,
                style: AppTextStyles.kPrimary14FontW500,
              ),
            ),
          ],
        );
      },
    );
  }

  static void showNoInternetDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          title: Center(
            child: Text(
              "no_internet_connection".tr,
              style: AppTextStyles.kBlack18FontW500,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                "check_your_connection".tr,
                style: AppTextStyles.kBlack16FontW500,
              ),
              Gap(20.h),
              CircularProgressIndicator(),
            ],
          ),
        );
      },
    );
  }
}
