import 'package:cogninue/features/levels/presentation/views/widgets/buy_levels_view_body.dart';
import 'package:flutter/material.dart';

class BuyLevelsView extends StatelessWidget {
  const BuyLevelsView({super.key});
  static const String id = '/buy_levels';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BuyLevelsViewBody(),
    );
  }
}