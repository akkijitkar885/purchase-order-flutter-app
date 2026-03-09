import 'package:flutter/material.dart';
import '../models/vendor_perf_model.dart';
import '../services/vendor_perf_service.dart';

class VendorPerfScreen extends StatefulWidget {
  final String material;

  const VendorPerfScreen({super.key, required this.material});

  @override
  State<VendorPerfScreen> createState() => _VendorPerfScreenState();
}

class _VendorPerfScreenState extends State<VendorPerfScreen> {
  late Future<List<VendorPerfModel>> vendorFuture;

  @override
  void initState() {
    super.initState();
    vendorFuture =
        VendorPerfService.fetchVendorPerf(widget.material);
  }

  Color getProgressColor(double percent) {
    if (percent >= 80) return Colors.green;
    if (percent >= 50) return Colors.orange;
    return Colors.red;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Material : ${widget.material}"),
      ),
      body: FutureBuilder<List<VendorPerfModel>>(
        future: vendorFuture,
        builder: (context, snapshot) {

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          }

          final data = snapshot.data ?? [];

          if (data.isEmpty) {
            return const Center(child: Text("No vendor data found"));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: data.length,
            itemBuilder: (context, index) {
              final vendor = data[index];
              final percent =
                  double.tryParse(vendor.averageDeliveryPercentage) ?? 0;

              return Card(
                elevation: 4,
                margin: const EdgeInsets.only(bottom: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,
                    children: [

                      /// Vendor Name
                      Text(
                        vendor.vendorName,
                        style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold),
                      ),

                      const SizedBox(height: 12),

                      /// Stats Row
                      Row(
                        mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                        children: [
                          _statBox(
                              "Total",
                              vendor.totalOrder.toString(),
                              Colors.blue),
                          _statBox(
                              "Delayed",
                              vendor.delayedOrder.toString(),
                              Colors.red),
                          _statBox(
                              "On-Time",
                              vendor.onTimeDelivery.toString(),
                              Colors.green),
                        ],
                      ),

                      const SizedBox(height: 16),

                      /// Progress Bar
                      Text(
                        "On-Time Performance: ${percent.toStringAsFixed(0)}%",
                        style: const TextStyle(
                            fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 6),
                      ClipRRect(
                        borderRadius:
                        BorderRadius.circular(10),
                        child: LinearProgressIndicator(
                          value: percent / 100,
                          minHeight: 10,
                          backgroundColor:
                          Colors.grey.shade300,
                          valueColor:
                          AlwaysStoppedAnimation<Color>(
                              getProgressColor(percent)),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  Widget _statBox(String title, String value, Color color) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: color),
        ),
        const SizedBox(height: 4),
        Text(
          title,
          style: const TextStyle(color: Colors.grey),
        )
      ],
    );
  }
}