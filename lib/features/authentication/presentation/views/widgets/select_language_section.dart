import 'package:cogninue/features/authentication/presentation/views/widgets/get_started_card.dart';
import 'package:cogninue/features/authentication/presentation/views/widgets/get_started_section.dart';
import 'package:cogninue/features/authentication/presentation/views/widgets/select_language_card.dart';
import 'package:flutter/material.dart';

class SelectLanguageSection extends StatelessWidget {
  const SelectLanguageSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Stack(
        children: [
          GetStartedIllustrations(),
          Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [SelectLanguageCard()],
          )
        ],
      ),
    );
  }
}
