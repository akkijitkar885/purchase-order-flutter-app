import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class VendorChart extends StatelessWidget {
  final List vendors;

  const VendorChart({super.key, required this.vendors});

  @override
  Widget build(BuildContext context) {

    if (vendors.isEmpty) {
      return const SizedBox();
    }

    List<FlSpot> delaySpots = [];
    List<FlSpot> rejectSpots = [];
    List<FlSpot> rateSpots = [];

    for (int i = 0; i < vendors.length; i++) {

      var v = vendors[i];

      double delay =
          double.tryParse(v["AvgDelayDays"]?.toString() ?? "0") ?? 0;

      double reject =
          double.tryParse(v["RejectionsPct"]?.toString() ?? "0") ?? 0;

      double rate =
          double.tryParse(v["Rate"]?.toString() ?? "0") ?? 0;

      delaySpots.add(FlSpot(i.toDouble(), delay));
      rejectSpots.add(FlSpot(i.toDouble(), reject));
      rateSpots.add(FlSpot(i.toDouble(), rate));
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [

            const Text(
              "Vendor Delivery vs Rejection",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            SizedBox(
              height: 220,
              child: LineChart(

                LineChartData(

                  gridData: FlGridData(show: true),

                  titlesData: FlTitlesData(

                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) {
                          return Text("V${value.toInt() + 1}");
                        },
                      ),
                    ),

                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(showTitles: true),
                    ),

                  ),

                  borderData: FlBorderData(show: true),

                  lineBarsData: [

                    LineChartBarData(
                      spots: delaySpots,
                      color: Colors.red,
                      isCurved: true,
                      dotData: FlDotData(show: true),
                    ),

                    LineChartBarData(
                      spots: rejectSpots,
                      color: Colors.blue,
                      isCurved: true,
                      dotData: FlDotData(show: true),
                    ),

                    LineChartBarData(
                      spots: rateSpots,
                      color: Colors.green,
                      isCurved: true,
                      dotData: FlDotData(show: true),
                    ),

                  ],
                ),
              ),
            ),

            const SizedBox(height: 10),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [

                Icon(Icons.square, color: Colors.red, size: 12),
                SizedBox(width: 4),
                Text("Delay"),

                SizedBox(width: 12),

                Icon(Icons.square, color: Colors.blue, size: 12),
                SizedBox(width: 4),
                Text("Rejection"),

                SizedBox(width: 12),

                Icon(Icons.square, color: Colors.green, size: 12),
                SizedBox(width: 4),
                Text("Rate"),

              ],
            )

          ],
        ),
      ),
    );
  }
}