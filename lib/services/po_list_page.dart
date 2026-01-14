import 'package:flutter/material.dart';
import 'package:purchase_order_app/services/po_pdf_screen.dart';
import '../models/po_model.dart';
import '../screens/po_list_page.dart';
import '../services/po_api_service.dart';


class POListPage extends StatefulWidget {
  const POListPage({super.key});

  @override
  State<POListPage> createState() => _POListPageState();
}

class _POListPageState extends State<POListPage> {
  PurchaseOrder? selectedPO;

  List<dynamic> poList = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    fetchPOs();
  }

  void fetchPOs() async {
    try {
      final data = await PoApiService().getAllPOs(top: 20, skip: 0);

      setState(() {
        poList = data;
        loading = false;
      });

    } catch (e) {
      print("Error fetching POs: $e");
      setState(() => loading = false);
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: Column(
          children: [

            // ✅ TOP HEADER
            buildTopHeader(),

            // ✅ PO LIST + DETAILS SECTION
            Expanded(
              child: Column(
                children: [

                  // PO LIST
                  Expanded(
                    child: ListView.builder(
                      itemCount: poList.length,
                      itemBuilder: (context, index) {
                        final po = poList[index];
                        return poCard(po);
                      },
                    ),
                  ),

                  // PO DETAILS
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }


  Widget poCard(dynamic po) {
    return GestureDetector(
      onTap: () async {
        final file = await PoApiService()
            .downloadPoPdf(po['Purchase_Order']);

        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => PoPdfScreen(
              file: file,
              poNumber: po['Purchase_Order'],
            ),
          ),
        );
      },

      child: Container(
        margin: const EdgeInsets.all(10),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.orange.shade100,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("PO NO: ${po['Purchase_Order']}"),
            Text("VENDOR: ${po['Name1']}"),
            Text("AMOUNT: ${po['Total_amount']} ${po['Currency_Key']}"),
            Text("Type: ${po['Purchasing_Doc_Type']}"),
            Text("Purchase Grp: ${po['Purchase_group_desc']}"),

            Align(
              alignment: Alignment.centerRight,
              child: Chip(
                label: Text("aging"),
                backgroundColor: Colors.red,
                labelStyle: const TextStyle(color: Colors.white),
              ),
            )
          ],
        ),
      ),
    );
  }


  Widget poDetails(dynamic po){
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Purchase Order :- ${po['Purchase_Order']}",
            style: const TextStyle(fontWeight: FontWeight.bold)),

        const SizedBox(height: 10),

        Expanded(
          child: Container(
            width: double.infinity,
            color: Colors.white,
            child: const Center(
              child: Text("PDF from SAP will appear here"),
            ),
          ),
        ),

        const SizedBox(height: 10),

        Row(
          children: [
            Expanded(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                onPressed: () {},
                child: const Text("Approve"),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                onPressed: () {},
                child: const Text("Reject"),
              ),
            ),
          ],
        )
      ],
    );
  }
}
