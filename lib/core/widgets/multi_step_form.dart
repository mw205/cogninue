import 'package:cogninue/core/utils/constants/app_text_styles.dart';
import 'package:cogninue/core/widgets/custom_back_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

import 'custom_stepper.dart';

class MultiStepForm extends StatefulWidget {
  const MultiStepForm({
    super.key,
    this.title,
    required this.pageController,
    this.onBackButtonPressed,
    this.steps,
    this.activeStep,
    this.onStepBackPressed,
    this.animationDuration,
    this.animationCurve,
    this.addPhotoButtonBuilder,
    this.hasStepper = true,
    required this.formPages,
  }) : assert(
          !hasStepper || (steps != null && activeStep != null),
          'If hasStepper is true, steps and activeStep must be provided',
        );
  final String? title;
  final PageController pageController;
  final int? steps;
  final int? activeStep;
  final VoidCallback? onBackButtonPressed; // Handles overall back navigation
  final VoidCallback? onStepBackPressed;
  final Duration? animationDuration;
  final Curve? animationCurve;
  final Widget Function(BuildContext context)?
      addPhotoButtonBuilder; // Optional: build your photo button
  final bool hasStepper;
  final List<Widget> formPages;

  @override
  State<MultiStepForm> createState() => _MultiStepFormState();
}

class _MultiStepFormState extends State<MultiStepForm> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsetsDirectional.only(start: 16.w, bottom: 24.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CustomBackButton(
                onPressed: () {
                  if (widget.activeStep! > 1 &&
                      widget.onStepBackPressed != null) {
                    widget.onStepBackPressed!();
                  } else if (widget.onBackButtonPressed != null) {
                    widget.onBackButtonPressed!();
                  } else if (Navigator.canPop(context) &&
                      widget.onStepBackPressed == null &&
                      widget.onBackButtonPressed == null) {
                    Navigator.pop(context);
                  }
                },
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  widget.title != null
                      ? Text(
                          widget.title!,
                          style: AppTextStyles.kBlack18FontW500,
                        )
                      : SizedBox(),
                  Gap(12.h),
                  widget.hasStepper
                      ? CustomStepper(
                          steps: widget.steps!,
                          activeSteps: widget.activeStep!,
                        )
                      : SizedBox(),
                ],
              ),
              Opacity(
                opacity: 0,
                child: IgnorePointer(
                  child: CustomBackButton(),
                ),
              )
            ],
          ),
        ),
        Column(
          children: [
            // Add photo button
            if (widget.addPhotoButtonBuilder != null)
              widget.addPhotoButtonBuilder!(context),
          ],
        ),
        Gap(32.h),
        Expanded(
          child: PageView(
            controller: widget.pageController,
            physics: const NeverScrollableScrollPhysics(),
            children: widget.formPages.map(
              (page) {
                return page;
              },
            ).toList(),
          ),
        ),
      ],
    );
  }
}
