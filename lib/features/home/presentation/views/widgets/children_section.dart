import 'package:cogninue/core/utils/constants/app_text_styles.dart';
import 'package:cogninue/features/home/data/models/child_entity.dart';
import 'package:cogninue/features/home/presentation/views/widgets/children_list_view.dart';
import 'package:cogninue/features/home/presentation/views/widgets/section_title.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class ChildrenSection extends StatelessWidget {
  const ChildrenSection(
      {super.key, required this.children, this.loading = false});
  final List<ChildEntity> children;
  final bool loading;
  @override
  Widget build(BuildContext context) {
    return children.isEmpty
        ? Center(
            child: Column(
              children: [
                Gap(100.h),
                Text(
                  "no_children_added".tr,
                  style: AppTextStyles.kBlack24FontW600,
                ),
                Gap(12),
                Text(
                  "start_adding_first_child".tr,
                  style: AppTextStyles.kBlack16FontW400,
                )
              ],
            ),
          )
        : Column(
            children: [
              Padding(
                padding: EdgeInsetsDirectional.only(start: 16.0),
                child: SectionTitle(title: "children".tr),
              ),
              if (children.isEmpty) const Column(),
              ChildrenListView(children: children),
              if (loading)
                const Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Center(child: CircularProgressIndicator()),
                )
            ],
          );
  }
}
