import 'package:cogninue/core/utils/constants/app_text_styles.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class TermsText extends StatelessWidget {
  const TermsText({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: RichText(
        textAlign: TextAlign.center,
        text: TextSpan(
          style: AppTextStyles.kTeretiaryColor14FontW500,
          children: [
            TextSpan(
                text: "${"agree_to_cogninue".tr} \n",
                style: AppTextStyles.kTeretiaryColor14FontW500),
            TextSpan(
              text: "terms_of_service".tr,
              style: AppTextStyles.kPrimary14FontW500,
            ),
            TextSpan(
                text: " ${"and".tr} ",
                style: AppTextStyles.kTeretiaryColor14FontW500),
            TextSpan(
              text: "privacy_policy".tr,
              style: AppTextStyles.kPrimary14FontW500,
            ),
          ],
        ),
      ),
    );
  }
}
