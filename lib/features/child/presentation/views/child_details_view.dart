import 'package:cogninue/core/di/di.dart';
import 'package:cogninue/features/child/presentation/view_model/child_details_cubit/child_details_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../core/repos/media_repository.dart';
import '../../../../gen/colors.gen.dart';
import '../../data/repos/child_repository.dart';
import '../view_model/edit_child_cubit/edit_child_cubit.dart';
import 'widgets/child_details_skeleton.dart';
import 'widgets/child_details_view_body.dart';

class ChildDetailsView extends StatelessWidget {
  const ChildDetailsView({super.key, required this.childId});
  static String id = "/child_details";
  final String childId;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) => EditChildCubit(
              serviceLocator.get<ChildRepository>(),
              serviceLocator.get<MediaRepository>(),
            ),
          ),
          BlocProvider(
            create: (context) =>
                ChildDetailsCubit(serviceLocator.get<ChildRepository>())
                  ..fetchDetails(childId),
          )
        ],
        child: BlocConsumer<ChildDetailsCubit, ChildDetailsState>(
          listener: (context, state) {
            if (state is ChildDetailsFailure) {
              Get.snackbar("error".tr, state.message);
            }
          },
          builder: (context, state) {
            if (state is ChildDetailsSuccess) {
              return ChildDetailsViewBody(child: state.child);
            } else {
              return Shimmer.fromColors(
                  baseColor: ColorName.neutral.withValues(alpha: 0.5),
                  highlightColor: ColorName.neutral.withValues(alpha: 0.1),
                  child: ChildDetailsSkeleton());
            }
          },
        ),
      ),
    );
  }
}
