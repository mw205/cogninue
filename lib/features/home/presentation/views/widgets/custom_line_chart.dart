import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class CustomLineChart extends StatelessWidget {
  const CustomLineChart({super.key, required this.data});
  final List<double> data;

  @override
  Widget build(BuildContext context) {
    List<FlSpot> generateSpots() {
      return List.generate(
        data.length,
        (index) => FlSpot(
          index.toDouble(),
          data[index],
        ),
      );
    }

    return SizedBox(
      child: LineChart(
        curve: Curves.easeIn,
        duration: Duration(milliseconds: 500),
        LineChartData(
          lineTouchData: LineTouchData(
            touchTooltipData: LineTouchTooltipData(
              getTooltipItems: (touchedSpots) {
                return touchedSpots.map((touchedSpot) {
                  return null;
                }).toList();
              },
              showOnTopOfTheChartBoxArea: false,
              fitInsideVertically: true,
            ),
          ),
          gridData: FlGridData(show: false),
          titlesData: FlTitlesData(show: false),
          borderData: FlBorderData(show: false),
          lineBarsData: [
            LineChartBarData(
              dotData: FlDotData(show: false),
              isCurved: true,
              spots: generateSpots(),
            ),
          ],
        ),
      ),
    );
  }
}
