import 'package:cogninue/features/levels/presentation/views/widgets/user_levels_view_body.dart';
import 'package:flutter/material.dart';

class ParentsLevelsInfoView extends StatelessWidget {
  const ParentsLevelsInfoView({super.key});
  static const String id = '/user_levels';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ParentsLevelsInfoViewBody(),
    );
  }
}
