import 'package:cogninue/features/home/data/models/child_entity.dart';
import 'package:cogninue/features/home/presentation/views/widgets/children_list_view.dart';
import 'package:cogninue/features/home/presentation/views/widgets/section_title.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ChildrenSection extends StatelessWidget {
  const ChildrenSection(
      {super.key, required this.children, this.loading = false});
  final List<ChildEntity> children;
  final bool loading;
  @override
  Widget build(BuildContext context) {
    return Column(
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
