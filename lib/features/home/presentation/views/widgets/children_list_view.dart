import 'package:cogninue/features/home/data/models/child.dart';
import 'package:cogninue/features/home/presentation/views/widgets/child_card.dart';
import 'package:flutter/material.dart';

class ChildrenListView extends StatelessWidget {
  const ChildrenListView({super.key, required this.children});
  final List<Child> children;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: children
          .map(
            (child) => ChildCard(child: child),
          )
          .toList(),
    );
  }
}
