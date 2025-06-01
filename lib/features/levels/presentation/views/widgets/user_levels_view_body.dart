import 'package:cogninue/features/levels/presentation/views/widgets/levels_app_bar.dart';
import 'package:cogninue/features/levels/presentation/views/widgets/progress_level_card_list_view.dart';
import 'package:flutter/material.dart';

class ParentsLevelsInfoViewBody extends StatelessWidget {
  const ParentsLevelsInfoViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          LevelsAppBar(title: "Ali,Levels"),
          ProgressLevelCardListView(),
        ],
      ),
    );
  }
}
