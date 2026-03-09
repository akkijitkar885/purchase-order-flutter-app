import 'package:flutter/material.dart';
import '../services/sap_odata_service.dart';

import '../widgets/material_table.dart';
import '../widgets/vendor_table.dart';
import '../widgets/delay_chart.dart';
import '../widgets/vendor_chart.dart';
import '../widgets/recommendation_panel.dart';


class AnalyticsScreen extends StatefulWidget {

  final String poNumber;

  const AnalyticsScreen({super.key, required this.poNumber});

  @override
  State<AnalyticsScreen> createState() => _AnalyticsScreenState();
}

class _AnalyticsScreenState extends State<AnalyticsScreen> {

  final SapOdataService service = SapOdataService();
  List materials = [];
  List vendors = [];

  List delayData = [];
  List rejectionData = [];
  String selectedMaterial = "";


  @override
  void initState() {
    super.initState();
    loadAnalytics();
  }

  // void loadAnalytics() async {
  //
  //   // materials = await service.getPoMaterials(widget.poNumber);
  //   Future.wait([
  //     service.getPoMaterials(widget.poNumber),
  //     service.getVendorPerformance(selectedMaterial)
  //   ]);
  //
  //   if (materials.isNotEmpty) {
  //
  //     selectedMaterial = materials.first["Matnr"];
  //
  //     // vendors =
  //     // await service.getVendorPerformance(selectedMaterial);
  //   }
  //
  //   setState(() {});
  // }

  // void loadAnalytics() async {
  //
  //   // 1️⃣ Get PO materials
  //   materials = await service.getPoMaterials(widget.poNumber);
  //
  //   if (materials.isNotEmpty) {
  //
  //     // safer parsing
  //     selectedMaterial =
  //         materials.first["productName"]?.toString() ?? "";
  //
  //     if (selectedMaterial.isNotEmpty) {
  //       vendors = await service.getVendorPerformance(selectedMaterial);
  //     }
  //   }
  //
  //   setState(() {});
  // }
  // void loadAnalytics() async {
  //
  //   materials = await service.getPoMaterials(widget.poNumber);
  //
  //   if (materials.isNotEmpty) {
  //
  //     selectedMaterial = materials.first["Matnr"];
  //
  //     vendors =
  //     await service.getVendorPerformance(selectedMaterial);
  //
  //   }
  //
  //   setState(() {});
  // }
  void loadAnalytics() async {

    materials = await service.getPoMaterials(widget.poNumber);

    delayData = await service.getDelay(widget.poNumber);

    rejectionData = await service.getRejection(widget.poNumber);

    if (materials.isNotEmpty) {

      selectedMaterial = materials.first["Matnr"];

      vendors =
      await service.getVendorPerformance(selectedMaterial);

    }

    setState(() {});
  }


  double calculateDelay(String sapDate) {

    if (sapDate.isEmpty) return 0;

    final timestamp =
    int.parse(sapDate.replaceAll(RegExp(r'[^0-9]'), ''));

    final deliveryDate =
    DateTime.fromMillisecondsSinceEpoch(timestamp);

    final today = DateTime.now();

    return today.difference(deliveryDate).inDays.toDouble();
  }


  // List<Map<String, dynamic>> buildMaterialPerformance() {
  //
  //   List<Map<String, dynamic>> output = [];
  //
  //   for (var m in materials) {
  //
  //     String mat = m["Matnr"];
  //     String item = m["Ebelp"];
  //
  //     double totalQty =
  //         double.tryParse(m["Menge"]?.toString() ?? "0") ?? 0;
  //
  //     double rate =
  //         double.tryParse(m["Netpr"]?.toString() ?? "0") ?? 0;
  //
  //     double delayDays = 0;
  //     double delayQty = 0;
  //
  //     double rejected = 0;
  //     double received = 0;
  //     double accepted = 0;
  //
  //     /// -------- Delay Data --------
  //     // for (var d in delayData) {
  //     //
  //     //   if (d["Matnr"] == mat &&
  //     //       d["Ebelp"] == item &&
  //     //       d["Ebeln"] == widget.poNumber) {
  //     //
  //     //     // delayDays =
  //     //     //     double.tryParse(d["DelayDays"]?.toString() ?? "0") ?? 0;
  //     //     // delayDays = calculateDelay(d["DelivDate"] ?? "");
  //     //     delayDays =
  //     //         double.tryParse(d["DelayDays"]?.toString() ?? "0") ?? 0;
  //     //
  //     //     delayQty =
  //     //         double.tryParse(d["OpenPoStk"]?.toString() ?? "0") ?? 0;
  //     //   }
  //     // }
  //
  //     for (var d in delayData) {
  //
  //       if (d["Matnr"] == mat &&
  //           d["Ebelp"] == item &&
  //           d["Ebeln"] == widget.poNumber) {
  //
  //         // delayDays =
  //         //     double.tryParse(d["DelayDays"]?.toString() ?? "0") ?? 0;
  //         delayDays =
  //             double.tryParse(d["DelayDays"]?.toString() ?? "0") ?? 0;
  //
  //         if (delayDays < 0) {
  //           delayDays = 0;
  //         }
  //
  //         delayQty =
  //             double.tryParse(d["OpenPoStk"]?.toString() ?? "0") ?? 0;
  //       }
  //     }
  //
  //     /// -------- Rejection Data --------
  //     // for (var r in rejectionData) {
  //     //
  //     //   if (r["Matnr"] == mat) {
  //     //
  //     //     rejected +=
  //     //         double.tryParse(r["RejectedQty"]?.toString() ?? "0") ?? 0;
  //     //
  //     //     received +=
  //     //         double.tryParse(r["ReceiptQty"]?.toString() ?? "0") ?? 0;
  //     //
  //     //     accepted +=
  //     //         double.tryParse(r["AcceptedQty"]?.toString() ?? "0") ?? 0;
  //     //   }
  //     // }
  //
  //     for (var r in rejectionData) {
  //
  //       if (r["Matnr"] == mat) {
  //
  //         rejected +=
  //             double.tryParse(r["RejectedQty"]?.toString() ?? "0") ?? 0;
  //
  //         accepted +=
  //             double.tryParse(r["AcceptedQty"]?.toString() ?? "0") ?? 0;
  //       }
  //     }
  //
  //     // double rejectionPct =
  //     // received == 0 ? 0 : (rejected / received) * 100;
  //     // double rejectionPct =
  //     // (accepted + rejected) == 0
  //     //     ? 0
  //     //     : (rejected / (accepted + rejected)) * 100;
  //     double rejectionPct =
  //     (accepted + rejected) == 0
  //         ? 0
  //         : (rejected / (accepted + rejected)) * 100;
  //
  //     // double variance = accepted - totalQty;
  //     double variance = delayQty - totalQty;
  //
  //     output.add({
  //       "material": mat,
  //       "avgDelay": delayDays.round(),
  //       "rejection": rejectionPct.round(),
  //       "rate": rate,
  //       "delayQty": delayQty,
  //       "totalQty": totalQty,
  //       "variance": variance.round()
  //     });
  //   }
  //
  //   return output;
  // }

  Future<void> loadVendorAnalytics(String material) async {

    selectedMaterial = material;

    try {

      // vendors = await service.getVendorPerformance(material);
      var allVendors = await service.getVendorPerformance(material);

      vendors = allVendors
          .where((v) => v["Material"] == material)
          .toList();

    } catch (e) {

      print("Vendor load error: $e");

    }

    if (!mounted) return;

    setState(() {});
  }


  List<Map<String, dynamic>> buildMaterialPerformance() {

    List<Map<String, dynamic>> output = [];

    for (var m in materials) {

      String mat = m["Matnr"];

      // find vendor performance record
      var perf = vendors.firstWhere(
            (v) => v["Material"] == mat,
        orElse: () => {},
      );

      output.add({
        "material": mat,

        // directly from SAP
        "avgDelay": double.tryParse(perf["AvgDelayDays"]?.toString() ?? "0") ?? 0,

        "rejection":
        double.tryParse(perf["RejectionsPct"]?.toString() ?? "0") ?? 0,

        "rate":
        double.tryParse(perf["Rate"]?.toString() ?? "0") ?? 0,

        "delayQty":
        double.tryParse(perf["DelayQty"]?.toString() ?? "0") ?? 0,

        "totalQty":
        double.tryParse(perf["TotalPOQty"]?.toString() ?? "0") ?? 0,

        "variance":
        double.tryParse(perf["DelVariance"]?.toString() ?? "0") ?? 0,
      });
    }

    return output;
  }

  @override
  Widget build(BuildContext context) {

    final perf = buildMaterialPerformance();
    return Scaffold(

      appBar: AppBar(
        title: Text("Analytics PO ${widget.poNumber}"),
      ),

      body: materials.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(

        padding: const EdgeInsets.all(12),

        child:
        // Column(
        //
        //   children: [
        //
        //     MaterialTable(materials: materials),
        //
        //     const SizedBox(height: 20),
        //
        //     DelayChart(materials: materials),
        //
        //     const SizedBox(height: 20),
        //
        //     VendorTable(vendors: vendors),
        //
        //     const SizedBox(height: 20),
        //
        //     VendorChart(vendors: vendors),
        //
        //     const SizedBox(height: 20),
        //
        //     RecommendationPanel(vendors: vendors)
        //
        //   ],
        // ),
        Column(
          children: [

            // MaterialTable(perf: perf),
            Text(
              "Material Performance - $selectedMaterial",
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            MaterialTable(
              perf: perf,
              onMaterialClick: loadVendorAnalytics,
            ),

            const SizedBox(height: 20),

            DelayChart(perf: perf),

            const SizedBox(height: 20),

            Text(
              "Vendor Performance - $selectedMaterial",
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),

            VendorTable(vendors: vendors),

            const SizedBox(height: 20),

            VendorChart(vendors: vendors),

            const SizedBox(height: 20),

            RecommendationPanel(vendors: vendors),

          ],
        )
      ),
    );
  }
}