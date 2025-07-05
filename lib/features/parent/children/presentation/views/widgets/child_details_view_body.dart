import 'package:cached_network_image/cached_network_image.dart';
import 'package:cogninue/core/models/child_model.dart';
import 'package:cogninue/core/widgets/custom_app_bar.dart';
import 'package:cogninue/features/parent/children/data/menu_item_model.dart';
import 'package:cogninue/core/cubits/child_details_cubit/child_details_cubit.dart';
import 'package:cogninue/features/parent/children/presentation/view_model/edit_child_cubit/edit_child_cubit.dart';
import 'package:cogninue/features/parent/children/presentation/views/widgets/child_info_section.dart';
import 'package:cogninue/features/parent/children/presentation/views/widgets/custom_menu_button.dart';
import 'package:cogninue/features/parent/children/presentation/views/widgets/donut_chart.dart';
import 'package:cogninue/features/parent/children/presentation/views/widgets/edit_child_view.dart';
import 'package:cogninue/features/parent/children/presentation/views/widgets/statistics_tile.dart';
import 'package:cogninue/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class ChildDetailsViewBody extends StatefulWidget {
  const ChildDetailsViewBody({
    super.key,
    required this.child,
  });

  final ChildModel child;

  @override
  State<ChildDetailsViewBody> createState() => _ChildDetailsViewBodyState();
}

class _ChildDetailsViewBodyState extends State<ChildDetailsViewBody> {
  late EditChildCubit editCubit;
  late ChildDetailsCubit detailsCubit;
  @override
  void initState() {
    editCubit = BlocProvider.of<EditChildCubit>(context);
    detailsCubit = BlocProvider.of<ChildDetailsCubit>(context);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    void showEditChildModalBottomSheet(EditChildCubit cubit) {
      showModalBottomSheet(
        showDragHandle: true,
        useSafeArea: true,
        context: context,
        isScrollControlled: true,
        builder: (context) => BlocProvider<EditChildCubit>(
          create: (context) => cubit,
          child: EditChildView(
            child: widget.child,
          ),
        ),
      );
    }

    return DefaultTabController(
      length: 2,
      child: CustomScrollView(
        slivers: <Widget>[
          SliverToBoxAdapter(
            child: Stack(
              children: [
                Hero(
                  transitionOnUserGestures: true,
                  tag: widget.child.image ?? '',
                  child: SizedBox(
                    height: 400.h,
                    width: double.maxFinite,
                    child: CachedNetworkImage(
                      imageUrl: widget.child.image!,
                      fit: BoxFit.cover,
                      errorWidget: (context, url, error) =>
                          const Center(child: Icon(Icons.error)),
                    ),
                  ),
                ),
                CustomAppBar(
                  actions: [
                    CustomMenuButton(
                      menuItems: [
                        MenuItemModel(
                          icon: Assets.images.qrcodeFill.svg(),
                          title: "edit_child".tr,
                          onTap: () {
                            showEditChildModalBottomSheet(editCubit);
                          },
                        ),
                        MenuItemModel(
                          icon: Assets.images.deleteFill.svg(),
                          title: "delete_child".tr,
                          onTap: () {
                            detailsCubit.deleteChild(
                              widget.child.id!.toString(),
                            );
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
          SliverToBoxAdapter(
            child: ChildInfoSection(child: widget.child),
          ),
          SliverPadding(
            padding: EdgeInsets.symmetric(
              horizontal: 18.w,
              vertical: 8.h,
            ),
            sliver: SliverToBoxAdapter(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(
                    width: 165.w,
                    height: 165.w,
                    child: DonutChart(
                      filledValue: 74,
                      showTitle: true,
                    ),
                  ),
                  Column(
                    spacing: 8.h,
                    children: [
                      StatisticsTile(
                        label: "last_use".tr,
                        amount: "2h,ago",
                      ),
                      StatisticsTile(
                        label: "duration_of_use".tr,
                        amount: "7h",
                      ),
                      StatisticsTile(
                        label: "levels_passed".tr,
                        amount: "2",
                      ),
                      StatisticsTile(
                        label: "levels_failed".tr,
                        amount: "3",
                      ),
                    ],
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
