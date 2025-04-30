import 'package:cogninue/core/widgets/custom_button.dart';
import 'package:cogninue/features/levels/presentation/views/widgets/level_card_list_view.dart';
import 'package:cogninue/features/levels/presentation/views/widgets/levels_app_bar.dart';
import 'package:cogninue/features/levels/presentation/views/widgets/custom_search_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class BuyLevelsViewBody extends StatelessWidget {
  const BuyLevelsViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SingleChildScrollView(
          child: Column(
            children: [
              LevelsAppBar(title: "Buy Levels"),
              Gap(20.h),
              CustomSearchBar(),
              LevelCardListView(),
            ],
          ),
        ),
        Spacer(),
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: CustomButton(
            onTap: () {},
            title: "Buy",
            borderRadius: 21.r,
          ),
        )
      ],
    );
  }
}
