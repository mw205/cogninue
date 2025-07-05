import 'package:cached_network_image/cached_network_image.dart';
import 'package:cogninue/core/utils/constants/app_text_styles.dart';
import 'package:cogninue/core/utils/helpers/helpers.dart';
import 'package:cogninue/core/widgets/custom_app_bar.dart';
import 'package:cogninue/core/widgets/custom_button.dart';
import 'package:cogninue/features/parent/profile/presentation/views/edit_profile_view.dart';
import 'package:cogninue/gen/colors.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class ProfileViewBody extends StatelessWidget {
  const ProfileViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    final String userName = "John Doe";
    final String userEmail = "john.doe@example.com";
    final String userPhone = "+1234567890";
    final String userGender = "Male";
    final String userImage =
        "https://www.gravatar.com/avatar/d41d8cd98f00b204e9800998ecf8427e?d=mm";

    return Column(
      children: [
        CustomAppBar(title: "profile".tr),
        Expanded(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Gap(24.h),
                // Profile Picture
                Container(
                  height: 120.w,
                  width: 120.w,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    image: DecorationImage(
                      image: CachedNetworkImageProvider(userImage),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Gap(16.h),
                // User Name
                Text(
                  userName,
                  style: AppTextStyles.kBlack28FontW600.copyWith(
                    fontFamily: Helpers.textIsArabic(text: userName)
                        ? AppTextStyles.arabicFontFamily
                        : AppTextStyles.englishFontFamily,
                  ),
                ),
                Gap(8.h),
                // User Email
                Text(
                  userEmail,
                  style: AppTextStyles.kTextTeretiary16FontW400,
                ),
                Gap(32.h),
                // Profile Information Section
                _buildProfileInfoTile(title: "email".tr, value: userEmail),
                Gap(16.h),
                _buildProfileInfoTile(
                    title: "phone_number".tr, value: userPhone),
                Gap(16.h),
                _buildProfileInfoTile(title: "gender".tr, value: userGender),
                Gap(32.h),
                // Buttons
                CustomButton(
                  onTap: () {
                    Get.toNamed(EditProfileView.id);
                  },
                  title: "edit_profile".tr,
                  borderRadius: 21.r,
                ),
                Gap(16.h),
                CustomButton(
                  onTap: () {
                    // Implement logout logic here
                  },
                  title: "logout".tr,
                  color: ColorName.error, // Example logout button color
                  borderRadius: 21.r,
                ),
                Gap(24.h),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildProfileInfoTile({required String title, required String value}) {
    return Container(
      decoration: BoxDecoration(
        color: ColorName.surfaceContainerPrimary,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: ListTile(
        title: Text(
          title,
          style: AppTextStyles.kBlack16FontW600,
        ),
        trailing: Text(
          value,
          style: AppTextStyles.kTextTeretiary16FontW500,
        ),
      ),
    );
  }
}
