import 'package:cogninue/features/home/data/models/child_entity.dart';
import 'package:cogninue/features/home/presentation/views/widgets/children_list_view.dart';
import 'package:cogninue/features/home/presentation/views/widgets/section_title.dart';
import 'package:cogninue/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ChildrenSection extends StatelessWidget {
  const ChildrenSection({super.key});

  @override
  Widget build(BuildContext context) {
    List<ChildEntity> children = [
      ChildEntity(
        name: "Ali Ahmed",
        age: 5,
        mood: "happy".tr,
        status: "active".tr,
        imageUrl: Assets.images.childMockup.path,
        moodHistory: [1, 2, 3, 2, 3, 1, 2, 3],
      ),
    ];
    return Column(
      children: [
        Padding(
          padding: EdgeInsetsDirectional.only(start: 16.0),
          child: SectionTitle(title: "children".tr),
        ),
        if (children.isEmpty) const Column(),
        ChildrenListView(children: children),
      ],
    );
  }
}
