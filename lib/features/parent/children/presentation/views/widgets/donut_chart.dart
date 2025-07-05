import 'package:cogninue/core/utils/constants/app_text_styles.dart';
import 'package:cogninue/gen/colors.gen.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DonutChart extends StatelessWidget {
  const DonutChart(
      {super.key, required this.filledValue, required this.showTitle});
  final double filledValue;
  final bool showTitle;
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        PieChart(
          PieChartData(
            sections: [
              PieChartSectionData(
                borderSide: BorderSide(
                  color: ColorName.primary,
                  width: 8.w,
                ),
                value: filledValue,
                showTitle: false,
              ),
              PieChartSectionData(
                value: 100 - filledValue,
                showTitle: false,
                color: ColorName.mintCream,
              ),
            ],
          ),
        ),
        Center(
          child: Padding(
            padding: EdgeInsets.all(showTitle ? 30.w : 0),
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: ColorName.surfaceContainerSecondary,
              ),
              child: showTitle
                  ? Center(
                      child: Text("${filledValue.toInt()}%",
                          style: AppTextStyles.kPrimary44FontW500),
                    )
                  : SizedBox(
                      height: 48.h,
                      width: 48.w,
                    ),
            ),
          ),
        ),
      ],
    );
  }
}
