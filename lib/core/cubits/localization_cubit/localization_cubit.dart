import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cogninue/core/models/locale_options.dart';
import 'package:cogninue/core/utils/constants/app_strings.dart';
import 'package:cogninue/features/language/presentation/views/widgets/select_language_card.dart';
import 'package:cogninue/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';

part 'localization_state.dart';
part 'localization_cubit.freezed.dart';

class LocalizationCubit extends Cubit<LocalizationState> {
  final box = Hive.box(AppStrings.kSettingsBox);

  List<LocaleOption> localeOptions = [
    LocaleOption(
      name: "Arabic",
      locale: const Locale("ar"),
      icon: Assets.images.arabicLogo.provider(),
    ),
    LocaleOption(
      name: "English",
      locale: const Locale("en"),
      icon: Assets.images.englishLogo.provider(),
    ),
  ];
  LocaleOption? currentLocaleOption;
  void onInit() {
    //if the user has selected any language then it will be saved to hive box "settings" and it will
    //be the locale and if not then it will be the device locale
    String? languageCode = box.get(AppStrings.kLanguageKey);
    if (languageCode != null) {
      currentLocaleOption = localeOptions
          .firstWhere((element) => element.locale.languageCode == languageCode);
    } else {
      currentLocaleOption = localeOptions.firstWhere((element) =>
          element.locale.languageCode == Get.deviceLocale?.languageCode);
    }
    Get.updateLocale(currentLocaleOption!.locale);
  }

  LocalizationCubit() : super(LocalizationState.initial());
  void changeLocale(LocaleOption option) {
    currentLocaleOption = option;
    Get.updateLocale(option.locale);
    box.put(AppStrings.kLanguageKey, option.locale.languageCode);
  }

  void setLanguage(Language language) {
    String languageCode = language == Language.english ? 'en' : 'ar';
    LocaleOption selectedOption = localeOptions.firstWhere(
      (option) => option.locale.languageCode == languageCode,
    );
    changeLocale(selectedOption);
  }
}
