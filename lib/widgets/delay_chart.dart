import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class DelayChart extends StatelessWidget {
  final List perf;

  const DelayChart({super.key, required this.perf});

  /// Legend widget
  Widget buildLegend(Color color, String text) {
    return Row(
      children: [
        Container(
          width: 18,
          height: 10,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(3),
          ),
        ),
        const SizedBox(width: 6),
        Text(
          text,
          style: const TextStyle(fontSize: 12),
        ),
        const SizedBox(width: 15),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    if (perf.isEmpty) return const SizedBox();

    List<FlSpot> delaySpots = [];
    List<FlSpot> rejectSpots = [];
    List<FlSpot> rateSpots = [];

    /// Find max rate for scaling
    double maxRate = 0;
    for (var p in perf) {
      double r = (p["rate"] ?? 0).toDouble();
      if (r > maxRate) maxRate = r;
    }

    /// Build spots
    for (int i = 0; i < perf.length; i++) {
      double delay = (perf[i]["avgDelay"] ?? 0).toDouble();
      double reject = (perf[i]["rejection"] ?? 0).toDouble();
      double rate = (perf[i]["rate"] ?? 0).toDouble();

      delaySpots.add(FlSpot(i.toDouble(), delay));
      rejectSpots.add(FlSpot(i.toDouble(), reject));

      /// scale rate so it fits delay graph range
      double scaledRate = (rate / maxRate) * 12;

      rateSpots.add(FlSpot(i.toDouble(), scaledRate));
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            /// Title
            const Text(
              "Delay vs Rejection vs Rate",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),

            const SizedBox(height: 6),

            /// Legend Indicators
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                buildLegend(Colors.red, "Avg Delay Days"),
                buildLegend(Colors.blue, "Rejections %"),
                buildLegend(Colors.green, "Rate / Unit"),
              ],
            ),

            const SizedBox(height: 10),

            /// Chart
            SizedBox(
              height: 220,
              child: LineChart(
                LineChartData(
                  minY: 0,
                  maxY: 13,
                  gridData: FlGridData(show: true),

                  titlesData: FlTitlesData(
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) {
                          if (value.toInt() >= perf.length) {
                            return const Text("");
                          }

                          return Padding(
                            padding: const EdgeInsets.only(top: 4),
                            child: Text(
                              perf[value.toInt()]["material"],
                              style: const TextStyle(fontSize: 10),
                            ),
                          );
                        },
                      ),
                    ),
                  ),

                  lineBarsData: [

                    /// 🔴 Avg Delay Days
                    LineChartBarData(
                      spots: delaySpots,
                      color: Colors.red,
                      isCurved: true,
                      barWidth: 3,
                      dotData: FlDotData(show: true),
                    ),

                    /// 🔵 Rejections %
                    LineChartBarData(
                      spots: rejectSpots,
                      color: Colors.blue,
                      isCurved: true,
                      barWidth: 3,
                      dotData: FlDotData(show: true),
                    ),

                    /// 🟢 Rate / Unit
                    LineChartBarData(
                      spots: rateSpots,
                      color: Colors.green,
                      isCurved: true,
                      barWidth: 3,
                      dotData: FlDotData(show: true),
                    ),
                  ],

                  /// Tooltip
                  lineTouchData: LineTouchData(
                    touchTooltipData: LineTouchTooltipData(
                      getTooltipItems: (touchedSpots) {
                        return touchedSpots.map((spot) {
                          int index = spot.x.toInt();
                          var p = perf[index];

                          return LineTooltipItem(
                            "${p["material"]}\n"
                                "Delay: ${p["avgDelay"]}\n"
                                "Reject: ${p["rejection"]}%\n"
                                "Rate: ${p["rate"]}",
                            const TextStyle(color: Colors.white),
                          );
                        }).toList();
                      },
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}