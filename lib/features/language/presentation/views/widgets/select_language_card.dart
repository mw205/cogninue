import 'package:cogninue/core/cubits/localization_cubit/localization_cubit.dart';
import 'package:cogninue/core/utils/app_utils.dart';
import 'package:cogninue/core/utils/constants/app_text_styles.dart';
import 'package:cogninue/core/widgets/custom_button.dart';
import 'package:cogninue/features/authentication/presentation/views/get_started_view.dart';
import 'package:cogninue/gen/assets.gen.dart';
import 'package:cogninue/gen/colors.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class SelectLanguageCard extends StatefulWidget {
  const SelectLanguageCard({super.key});

  @override
  State<SelectLanguageCard> createState() => _SelectLanguageCardState();
}

enum Language { english, arabic }

class _SelectLanguageCardState extends State<SelectLanguageCard> {
  late LocalizationCubit localizationCubit;
  Language? selectedLanguage;
  bool isButtonEnabled = false;

  @override
  void initState() {
    localizationCubit = BlocProvider.of<LocalizationCubit>(context);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(12.h),
      child: Container(
        decoration: BoxDecoration(
          color: ColorName.containerSecondary,
          borderRadius: BorderRadius.circular(32.r),
        ),
        width: AppScreenUtils.w,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Gap(24.h),
              Text(
                "${"choose_language".tr} ",
                style: AppTextStyles.kBlack24FontW600,
              ),
              Gap(16.h),
              selectLanguageButton(Language.english, "${"English".tr} "),
              Gap(16.h),
              selectLanguageButton(Language.arabic, "${"Arabic".tr} "),
              Gap(12.h),
              Padding(
                padding: EdgeInsets.only(
                  bottom: 24.h,
                  top: 16.h,
                ),
                child: CustomButton(
                  enabeled: isButtonEnabled,
                  borderRadius: 21.r,
                  title: "continue".tr,
                  color:
                      isButtonEnabled ? ColorName.primary : ColorName.neutral80,
                  onTap: isButtonEnabled
                      ? () {
                          localizationCubit.setLanguage(selectedLanguage!);
                          Get.offNamed(GetStartedView.id);
                        }
                      : null,
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget selectLanguageButton(Language language, String text) {
    bool isSelected = selectedLanguage == language;
    return CustomButton(
      onTap: () {
        setState(() {
          selectedLanguage = language;
          isButtonEnabled = true;
        });
      },
      title: text,
      borderRadius: 20.r,
      color: Colors.transparent,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeInOut,
        decoration: BoxDecoration(
          color: ColorName.containerQuanternary,
          borderRadius: BorderRadius.circular(20.r),
        ),
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 18.5.h),
        child: Row(
          children: [
            isSelected
                ? Assets.images.radioboxFill.svg()
                : Assets.images.radioboxLine.svg(),
            Gap(10.w),
            Text(
              text,
              style: isSelected
                  ? AppTextStyles.kPrimary18FontW500
                  : AppTextStyles.kBlack18FontW500,
            ),
          ],
        ),
      ),
    );
  }
}
