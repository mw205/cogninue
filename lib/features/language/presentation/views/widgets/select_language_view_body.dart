import 'dart:async';
import 'package:cogninue/core/utils/dialogs_utils.dart';
import 'package:cogninue/core/widgets/custom_app_bar_with_logo.dart';
import 'package:cogninue/features/authentication/presentation/views/widgets/get_started_title.dart';
import 'package:cogninue/features/language/presentation/views/widgets/select_language_section.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';

class SelectLanguageViewBody extends StatefulWidget {
  const SelectLanguageViewBody({super.key});

  @override
  State<SelectLanguageViewBody> createState() => _SelectLanguageViewBodyState();
}

class _SelectLanguageViewBodyState extends State<SelectLanguageViewBody> {
  bool isConnectedToInternet = true;
  StreamSubscription? _internetConnectionStreamSubscription;

  @override
  void initState() {
    super.initState();
    _internetConnectionStreamSubscription =
        InternetConnection().onStatusChange.listen(
      (event) {
        switch (event) {
          case InternetStatus.connected:
            if (!isConnectedToInternet) {
              setState(() {
                isConnectedToInternet = true;
              },);
              Get.back();
            }
            break;

          case InternetStatus.disconnected:
            if (isConnectedToInternet) {
              setState(() {
                isConnectedToInternet = false;
              });
              DialogsUtils.showNoInternetDialog(context);
            }
            break;
        }
      },
    );
  }

  @override
  void dispose() {
    _internetConnectionStreamSubscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomAppBarWithLogo(),
        GetStartedTitle(),
        SelectLanguageSection()
      ],
    );
  }
}
