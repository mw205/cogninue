import 'package:cogninue/features/authentication/presentation/view_models/get_started_cubit/get_started_cubit.dart';
import 'package:cogninue/features/authentication/presentation/views/widgets/get_started_card.dart';
import 'package:cogninue/features/authentication/presentation/views/widgets/register_as_parent_card.dart';
import 'package:cogninue/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class GetStartedSection extends StatelessWidget {
  const GetStartedSection({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Stack(
        children: [
          GetStartedIllustrations(),
          Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              BlocBuilder<GetStartedCubit, GetStartedState>(
                builder: (context, state) {
                  return AnimatedSwitcher(
                    duration: Duration(milliseconds: 500), // Animation duration
                    transitionBuilder: (child, animation) {
                      return FadeTransition(
                        opacity: animation,
                        child: child,
                      );
                    },
                    child: state is ParentChosenState
                        ? RegisterAsParentCard()
                        : GetStartedCard(),
                  );
                },
              ),
            ],
          )
        ],
      ),
    );
  }
}

class GetStartedIllustrations extends StatelessWidget {
  const GetStartedIllustrations({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Stack(
        children: [
          SizedBox(
            height: 400.h,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Assets.images.illustration1.svg(width: 170.w),
              ],
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Assets.images.illustration2.svg(),
            ],
          ),
        ],
      ),
    );
  }
}
