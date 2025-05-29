import 'package:cached_network_image/cached_network_image.dart';
import 'package:cogninue/core/utils/constants/app_text_styles.dart';
import 'package:cogninue/core/utils/helpers/helpers.dart';
import 'package:cogninue/features/home/presentation/view_models/children_list_cubit/children_list_cubit.dart';
import 'package:cogninue/features/home/presentation/view_models/home_cubit/home_cubit.dart';
import 'package:cogninue/features/home/presentation/views/widgets/add_child_card.dart';
import 'package:cogninue/features/home/presentation/views/widgets/children_list_skeleton.dart';
import 'package:cogninue/features/home/presentation/views/widgets/children_section.dart';
import 'package:cogninue/features/home/presentation/views/widgets/home_view_skeleton.dart';
import 'package:cogninue/gen/colors.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';

class HomeViewBody extends StatelessWidget {
  const HomeViewBody({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<HomeCubit, HomeState>(
      listener: (context, state) {
        if (state is FetchParentDataFailure) {
          Get.snackbar("error".tr, state.errorMessage);
        }
      },
      builder: (context, state) {
        if (state is FetchParentDataSuccess) {
          return CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              SliverPadding(
                padding: EdgeInsets.only(top: 12.h),
                sliver: SliverAppBar(
                  title: RichText(
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: "${"hi".tr} ,",
                          style: AppTextStyles.kBlack32FontW600,
                        ),
                        TextSpan(
                          text: " ${state.parent.name}",
                          style: AppTextStyles.kBlack32FontW600.copyWith(
                            fontFamily:
                                Helpers.textIsArabic(text: state.parent.name!)
                                    ? AppTextStyles.arabicFontFamily
                                    : AppTextStyles.englishFontFamily,
                          ),
                        ),
                      ],
                    ),
                  ),
                  actions: [
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: Container(
                        height: 48.h,
                        width: 48.h,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          image: DecorationImage(
                            image: CachedNetworkImageProvider(state
                                    .parent.image ??
                                "https://www.gravatar.com/avatar/d41d8cd98f00b204e9800998ecf8427e?d=mm"),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SliverToBoxAdapter(child: AddChildCard()),
              SliverFillViewport(
                delegate: SliverChildListDelegate(
                  [
                    BlocConsumer<ChildrenListCubit, ChildrenListState>(
                      listener: (context, state) {
                        if (state is ChildrenListFailure) {
                          Get.snackbar("error".tr, state.message);
                        }
                      },
                      builder: (context, state) {
                        if (state is ChildrenListSuccess) {
                          return ChildrenSection(
                            children: state.children,
                            loading: false,
                          );
                        } else if (state is ChildrenListLoadingMore) {
                          return ChildrenSection(
                            children: state.children,
                            loading: true,
                          );
                        } else if (state is ChildrenListLoading) {
                          return Shimmer.fromColors(
                            baseColor: ColorName.neutral.withValues(alpha: 0.5),
                            highlightColor:
                                ColorName.neutral.withValues(alpha: 0.1),
                            child: ChildrenListSkeleton(
                              placeholderColor: Colors.grey,
                            ),
                          );
                        } else {
                          return const SizedBox.shrink();
                        }
                      },
                    ),
                  ],
                ),
              )
            ],
          );
        } else {
          return Shimmer.fromColors(
            baseColor: ColorName.neutral.withValues(alpha: 0.5),
            highlightColor: ColorName.neutral.withValues(alpha: 0.1),
            child: HomeViewSkeleton(),
          );
        }
      },
    );
  }
}
