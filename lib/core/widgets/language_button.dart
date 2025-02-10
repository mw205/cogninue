import 'package:cogninue/core/cubits/localization_cubit/localization_cubit.dart';
import 'package:cogninue/core/models/locale_options.dart';
import 'package:cogninue/core/utils/constants/app_text_styles.dart';
import 'package:cogninue/gen/colors.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class LanguageButton extends StatefulWidget {
  const LanguageButton({super.key});

  @override
  State<LanguageButton> createState() => _LanguageButtonState();
}

class _LanguageButtonState extends State<LanguageButton> {
  late LocalizationCubit localizationCubit;
  @override
  void initState() {
    localizationCubit = BlocProvider.of<LocalizationCubit>(context);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return DropdownButtonHideUnderline(
      child: DropdownButton<LocaleOption>(
        alignment: AlignmentDirectional.centerEnd,
        menuWidth: 180.w,
        iconSize: 0,
        value: localizationCubit.currentLocaleOption,
        dropdownColor: ColorName.surfaceContainerQuanternary,
        items: List.generate(
          localizationCubit.localeOptions.length,
          (index) {
            final option = localizationCubit.localeOptions[index];
            return DropdownMenuItem<LocaleOption>(
              value: option,
              child: Container(
                margin: EdgeInsets.symmetric(horizontal: 8.w),
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                decoration: BoxDecoration(
                  color: ColorName.surfaceContainerQuanternary,
                  borderRadius: BorderRadius.circular(16.r),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Padding(
                      padding: EdgeInsetsDirectional.only(end: 8.w),
                      child: Text(
                        option.name.tr,
                        style: AppTextStyles.kBlack16FontW500,
                      ),
                    ),
                    Container(
                      width: 40.w,
                      height: 40.w,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10.r),
                        image: DecorationImage(
                          fit: BoxFit.cover,
                          image: option.icon,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
        onChanged: (value) {
          localizationCubit.changeLocale(value!);
        },
      ),
    );
  }
}
