import 'package:cogninue/core/cubits/child_details_cubit/child_details_cubit.dart';
import 'package:cogninue/core/di/di.dart';
import 'package:cogninue/core/utils/constants/app_strings.dart';
import 'package:cogninue/core/utils/helpers/local_storage_helper.dart';
import 'package:cogninue/features/child/home/presentation/widgets/child_home_view_body.dart';
import 'package:cogninue/features/child/home/presentation/widgets/child_home_view_skeleton.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';

import '../../../../../core/models/child_model.dart';
import '../../../../parent/children/data/repos/child_repository.dart';

class ChildHomeView extends StatefulWidget {
  const ChildHomeView({super.key});

  static String id = "/child_home_view";

  @override
  State<ChildHomeView> createState() => _ChildHomeViewState();
}

class _ChildHomeViewState extends State<ChildHomeView> {
  late ChildModel? childModel;

  @override
  void initState() {
    childModel = LocalStorageHelper.getData<ChildModel>(
      boxName: AppStrings.kLoggedInChildBox,
      key: AppStrings.kLoggedInChildKey,
    );
    print(childModel);

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocProvider(
        create: (context) =>
            ChildDetailsCubit(serviceLocator.get<ChildRepository>())
              ..fetchDetails(childModel!.id.toString()),
        child: Builder(builder: (context) {
          return BlocConsumer<ChildDetailsCubit, ChildDetailsState>(
            listener: (context, state) {
              if (state is ChildDetailsFailure) {
                Get.snackbar("error".tr, state.message);
              }
            },
            builder: (context, state) {
              if (state is ChildDetailsSuccess) {
                return ChildHomeViewBody(child: state.child);
              } else {
                return const ChildHomeViewSkeleton();
              }
            },
          );
        }),
      ),
    );
  }
}
