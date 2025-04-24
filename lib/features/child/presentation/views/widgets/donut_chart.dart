import 'package:cogninue/core/utils/constants/app_text_styles.dart';
import 'package:cogninue/gen/colors.gen.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DonutChart extends StatelessWidget {
  const DonutChart({super.key});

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
                value: 74.0,
                showTitle: false,
                radius: 120.r,
              ),
              PieChartSectionData(
                value: 26.0,
                showTitle: false,
                radius: 120.r,
                color: ColorName.mintCream,
              ),
            ],
          ),
        ),
        Center(
          child: Padding(
            padding: EdgeInsets.all(30.w),
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: ColorName.surfaceContainerSecondary,
              ),
              child: Center(
                child: Text("74%", style: AppTextStyles.kPrimary48FontW500),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
