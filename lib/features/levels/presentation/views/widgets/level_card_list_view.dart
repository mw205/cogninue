import 'package:cogninue/features/levels/presentation/views/widgets/level_card.dart';
import 'package:flutter/material.dart';

class LevelCardListView extends StatelessWidget {
  const LevelCardListView({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: 3,
      itemBuilder: (context, index) => const LevelCard(),
      shrinkWrap: true,
      physics: BouncingScrollPhysics(),
    );
  }
}
