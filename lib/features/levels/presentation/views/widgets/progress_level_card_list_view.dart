import 'package:cogninue/features/levels/presentation/views/widgets/progress_level_card.dart';
import 'package:flutter/material.dart';

class ProgressLevelCardListView extends StatelessWidget {
  const ProgressLevelCardListView({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: 3,
      itemBuilder: (context, index) => const ProgressLevelCard(),
      shrinkWrap: true,
      physics: BouncingScrollPhysics(),
    );
  }
}
