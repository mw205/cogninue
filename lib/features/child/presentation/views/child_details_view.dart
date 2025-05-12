import 'package:cogninue/features/child/presentation/view_model/child_details_cubit/child_details_cubit.dart';
import 'package:cogninue/features/child/presentation/views/widgets/chlid_details_view_body.dart';
import 'package:cogninue/features/home/data/models/child_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../view_model/edit_child_cubit/edit_child_cubit.dart';

class ChildDetailsView extends StatelessWidget {
  const ChildDetailsView({super.key, required this.child});
  static String id = "/child_details";
  final ChildEntity child;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) => EditChildCubit(child: child),
          ),
          BlocProvider(
            create: (context) => ChildDetailsCubit(),
          )
        ],
        child: ChlidDetailsViewBody(child: child),
      ),
    );
  }
}
