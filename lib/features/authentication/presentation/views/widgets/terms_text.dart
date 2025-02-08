import 'package:cogninue/core/utils/constants/app_text_styles.dart';
import 'package:flutter/widgets.dart';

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
                text: "By continuing, you agree to soar \n",
                style: AppTextStyles.kTeretiaryColor14FontW500),
            TextSpan(
              text: "Terms of Service",
              style: AppTextStyles.kPrimary14FontW500,
            ),
            TextSpan(
                text: " and ", style: AppTextStyles.kTeretiaryColor14FontW500),
            TextSpan(
              text: "Privacy Policy",
              style: AppTextStyles.kPrimary14FontW500,
            ),
          ],
        ),
      ),
    );
  }
}
