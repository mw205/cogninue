import 'package:cogninue/core/widgets/custom_app_bar_with_logo.dart';
import 'package:cogninue/features/authentication/presentation/views/widgets/get_started_title.dart';
import 'package:cogninue/features/authentication/presentation/views/widgets/select_language_section.dart';
import 'package:flutter/material.dart';

class SelectLanguageViewBody extends StatelessWidget {
  const SelectLanguageViewBody({super.key});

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
