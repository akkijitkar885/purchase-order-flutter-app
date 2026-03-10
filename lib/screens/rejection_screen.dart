import 'package:flutter/material.dart';

import '../models/rejection_model.dart';
import '../services/rejection_service.dart';




class RejectionScreen extends StatefulWidget {

  final String poNumber;

  const RejectionScreen({super.key, required this.poNumber});

  @override
  State<RejectionScreen> createState() => _RejectionScreenState();
}

class _RejectionScreenState extends State<RejectionScreen> {

  late Future<List<RejectionModel>> futureData;

  @override
  void initState() {
    super.initState();
    futureData = RejectionModelService.fetchRejection(widget.poNumber);
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: Text("Rejection Details"),
      ),

      body: FutureBuilder<List<RejectionModel>>(
        future: futureData,
        builder: (context, snapshot) {

          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData) {
            return Center(child: Text("No Data"));
          }

          final list = snapshot.data!;

          return ListView.builder(
            itemCount: list.length,
            itemBuilder: (context, index) {

              final item = list[index];

              return Card(
                margin: EdgeInsets.all(10),
                elevation: 3,

                child: Padding(
                  padding: EdgeInsets.all(12),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            item.material,
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16),
                          ),

                          Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                                color: Colors.red.shade100,
                                borderRadius: BorderRadius.circular(20)),
                            child: Text(
                              item.type,
                              style: TextStyle(
                                  color: Colors.red,
                                  fontSize: 12),
                            ),
                          )
                        ],
                      ),

                      SizedBox(height: 6),

                      Text(
                        item.description,
                        style: TextStyle(fontSize: 13),
                      ),

                      SizedBox(height: 10),

                      Row(
                        mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                        children: [
                          _qtyBox("Receipt", item.receiptQty),
                          _qtyBox("Accepted", item.acceptedQty),
                          _qtyBox("Rejected", item.rejectedQty,
                              isReject: true),
                        ],
                      )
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

  Widget _qtyBox(String title, String qty, {bool isReject = false}) {

    return Column(
      children: [

        Text(
          title,
          style: TextStyle(fontSize: 12),
        ),

        SizedBox(height: 3),

        Text(
          qty,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: isReject ? Colors.red : Colors.black,
          ),
        )
      ],
    );
  }
}