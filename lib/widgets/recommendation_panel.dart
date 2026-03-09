import 'package:flutter/material.dart';

class RecommendationPanel extends StatelessWidget {

  final List vendors;

  const RecommendationPanel({super.key, required this.vendors});

  @override
  Widget build(BuildContext context) {

    if (vendors.isEmpty) {
      return const Text("No vendor analytics available");
    }

    /// Convert everything safely to double
    List<double> delays = vendors.map((v) {
      var value = v["DelayDays"];

      if (value == null) return 0.0;

      if (value is int) return value.toDouble();

      if (value is double) return value;

      return double.tryParse(value.toString()) ?? 0.0;

    }).toList();

    double avgDelay =
        delays.reduce((a, b) => a + b) / delays.length;

    String recommendation;

    if (avgDelay > 10) {
      recommendation =
      "⚠ High vendor delay detected. Consider alternate sourcing.";
    } else if (avgDelay > 5) {
      recommendation =
      "⚠ Vendor performance moderate. Monitor deliveries.";
    } else {
      recommendation =
      "✅ Vendor delivery performance is good.";
    }

    return Card(
      elevation: 3,
      color: Colors.blueGrey.shade50,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const Text(
              "AI Recommendation",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              recommendation,
              style: const TextStyle(fontSize: 16),
            ),

            const SizedBox(height: 10),

            Text(
              "Average Delay: ${avgDelay.toStringAsFixed(2)} days",
              style: const TextStyle(
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}