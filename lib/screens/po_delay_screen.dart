import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:purchase_order_app/screens/vendor_perf_screen.dart';
import '../models/po_delay_model.dart';
import '../services/po_delay_service.dart';


class PoDelayScreen extends StatefulWidget {
  final String poNumber;

  const PoDelayScreen({super.key, required this.poNumber});

  @override
  State<PoDelayScreen> createState() => _PoDelayScreenState();
}

class _PoDelayScreenState extends State<PoDelayScreen> {
  late Future<List<PoDelayModel>> delayFuture;

  @override
  void initState() {
    super.initState();
    delayFuture = PoDelayService.fetchDelay(widget.poNumber);
  }

  String formatDate(DateTime date) {
    return DateFormat('dd MMM yyyy').format(date);
  }

  Color delayColor(int days) {
    if (days >= 10) return Colors.red;
    if (days >= 5) return Colors.orange;
    return Colors.green;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Delay Details - ${widget.poNumber}"),
      ),
      body: FutureBuilder<List<PoDelayModel>>(
        future: delayFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          }

          final data = snapshot.data ?? [];

          if (data.isEmpty) {
            return const Center(child: Text("No delay data found"));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: data.length,
            itemBuilder: (context, index) {
              final item = data[index];

              return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => VendorPerfScreen(
                          material: item.material,   // 👈 PASS DYNAMIC MATERIAL HERE
                        ),
                      ),
                    );
                  },
                  child: Card(
                elevation: 3,
                margin: const EdgeInsets.only(bottom: 12),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.material,
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                      const SizedBox(height: 6),
                      Text(item.description),
                      const SizedBox(height: 10),
                      Row(
                        mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment:
                            CrossAxisAlignment.start,
                            children: [
                              const Text("Delivery",
                                  style:
                                  TextStyle(color: Colors.grey)),
                              Text(formatDate(item.deliveryDate)),
                            ],
                          ),
                          Column(
                            crossAxisAlignment:
                            CrossAxisAlignment.start,
                            children: [
                              const Text("Post",
                                  style:
                                  TextStyle(color: Colors.grey)),
                              Text(formatDate(item.postDate)),
                            ],
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 6),
                            decoration: BoxDecoration(
                              color: delayColor(item.delayDays)
                                  .withOpacity(0.1),
                              borderRadius:
                              BorderRadius.circular(20),
                            ),
                            child: Text(
                              "${item.delayDays} Days",
                              style: TextStyle(
                                  color:
                                  delayColor(item.delayDays),
                                  fontWeight: FontWeight.bold),
                            ),
                          )
                        ],
                      )
                    ],
                  ),
                ),
              ),);
            },
          );
        },
      ),
    );
  }
}