import 'package:cogninue/core/utils/constants/app_text_styles.dart';
import 'package:cogninue/features/home/presentation/views/widgets/add_child_card.dart';
import 'package:cogninue/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});
  static const String id = "/home";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Hi , John Doe",
          style: AppTextStyles.kBlack32FontW600,
        ),
        actions: [
          Container(
            height: 48.h,
            width: 48.h,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              image: DecorationImage(
                image: Assets.images.person.provider(),
                fit: BoxFit.cover,
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          AddChildCard(),
        ],
      ),
    );
  }
}
