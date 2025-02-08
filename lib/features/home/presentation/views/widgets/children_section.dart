import 'package:cogninue/features/home/data/models/child.dart';
import 'package:cogninue/features/home/presentation/views/widgets/children_list_view.dart';
import 'package:cogninue/features/home/presentation/views/widgets/section_title.dart';
import 'package:cogninue/gen/assets.gen.dart';
import 'package:flutter/material.dart';

class ChildrenSection extends StatelessWidget {
  const ChildrenSection({super.key});

  @override
  Widget build(BuildContext context) {
    List<Child> children = [
      Child(
        name: "Ali Ahmed",
        age: 5,
        mood: "Happy",
        status: "Active",
        imageUrl: Assets.images.childMockup.path,
        moodHistory: [1, 2, 3, 2, 3, 1, 2, 3],
      ),
      Child(
        name: "Ali Ahmed",
        age: 5,
        mood: "Happy",
        status: "Active",
        imageUrl: Assets.images.childMockup.path,
        moodHistory: [1, 2, 3, 2, 3, 1, 2, 3],
      )
    ];
    return Column(
      children: [
        Padding(
          padding: EdgeInsetsDirectional.only(start: 16.0),
          child: SectionTitle(title: "Children"),
        ),
        if (children.isEmpty) const Column(),
        ChildrenListView(children: children),
      ],
    );
  }
}
