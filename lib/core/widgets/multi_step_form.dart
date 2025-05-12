import 'package:cogninue/core/utils/constants/app_text_styles.dart';
import 'package:cogninue/core/widgets/custom_back_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class MultiStepForm extends StatefulWidget {
  const MultiStepForm({
    super.key,
    this.title,
    required this.pageController,
    this.onBackButtonPressed,
    required this.steps,
    required this.activeStep,
    this.onStepBackPressed,
    this.animationDuration,
    this.animationCurve,
    this.addPhotoButtonBuilder,
    this.stepperBuilder,
    required this.formPages,
  });

  final String? title;
  final PageController pageController;
  final int steps;
  final int activeStep;
  final VoidCallback? onBackButtonPressed; // Handles overall back navigation
  final VoidCallback? onStepBackPressed;
  final Duration? animationDuration;
  final Curve? animationCurve;
  final Widget Function(BuildContext context)?
      addPhotoButtonBuilder; // Optional: build your photo button
  final Widget Function(BuildContext context, int activeStep, int totalSteps)?
      stepperBuilder;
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
            children: [
              CustomBackButton(
                onPressed: () {
                  if (widget.activeStep > 1 &&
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
              Spacer(),
              widget.title != null
                  ? Text(
                      widget.title!,
                      style: AppTextStyles.kBlack18FontW500,
                    )
                  : Spacer(),
              Spacer()
            ],
          ),
        ),
        Column(
          children: [
            if (widget.stepperBuilder != null)
              widget.stepperBuilder!(context, widget.activeStep, widget.steps)
            else if (widget.steps > 0)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  widget.steps,
                  (index) {
                    return Container(
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(
                        color: index < widget.activeStep
                            ? Colors.blue
                            : Colors.grey,
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                          child: Text('${index + 1}',
                              style: TextStyle(color: Colors.white))),
                    );
                  },
                ),
              ),
            Gap(16.h),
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
            children: widget.formPages.map((page) {
              return page;
            }).toList(),
          ),
        ),
      ],
    );
  }
}
