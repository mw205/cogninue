import 'package:cogninue/core/utils/constants/app_text_styles.dart';
import 'package:cogninue/gen/colors.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../../data/menu_item_model.dart';

class CustomMenuButton extends StatelessWidget {
  const CustomMenuButton({
    super.key,
    required this.menuItems,
  });
  final List<MenuItemModel> menuItems;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Container(
        decoration: BoxDecoration(
          color: ColorName.surfaceContainerQuanternary,
          shape: BoxShape.circle,
        ),
        child: Center(
          child: PopupMenuButton(
            itemBuilder: (context) {
              List<PopupMenuItem> items = [];
              for (var item in menuItems) {
                items.add(
                  PopupMenuItem(
                    onTap: item.onTap,
                    child: Row(
                      children: [
                        item.icon,
                        Gap(1.50.w),
                        Text(
                          item.title.tr,
                          style: AppTextStyles.kBlack14FontW500,
                        ),
                      ],
                    ),
                  ),
                );
              }
              return items;
            },
            borderRadius: BorderRadius.circular(12.r),
            surfaceTintColor: ColorName.surfaceContainerSecondary,
          ),
        ),
      ),
    );
  }
}
