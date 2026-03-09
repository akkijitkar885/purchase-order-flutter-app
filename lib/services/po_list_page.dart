// import 'package:flutter/material.dart';
// import 'package:purchase_order_app/services/dashboard_page.dart';
// import 'package:purchase_order_app/services/po_pdf_screen.dart';
// import '../controllers/po_controller.dart';
// import '../models/po_model.dart';
// import '../services/po_api_service.dart';
// import '../widgets/top_header.dart';
// import 'auth_service.dart';
//
// class POListPage extends StatefulWidget {
//   const POListPage({super.key});
//
//   @override
//   State<POListPage> createState() => _POListPageState();
// }
//
//
// class _POListPageState extends State<POListPage> {
//   final PoController controller = PoController();
//
//
//   PoModel? selectedPO;
//   List<dynamic> poList = [];
//   bool loading = true;
//   int currentIndex = -1;
//
//
//   //aging logic
//   int calculateAgeDays(String rawDate) {
//     if (rawDate.length != 8) return 0;
//
//     final year = int.parse(rawDate.substring(0, 4));
//     final month = int.parse(rawDate.substring(4, 6));
//     final day = int.parse(rawDate.substring(6, 8));
//
//     final poDate = DateTime(year, month, day);
//     final today = DateTime.now();
//
//     return today.difference(poDate).inDays;
//   }
//
//   Color getAgeColor(int days) {
//     if (days < 3) {
//       return Colors.green;
//     } else if (days >= 3 && days <= 5) {
//       return Colors.orange;
//     } else {
//       return Colors.red;
//     }
//   }
//
//
//
//   @override
//   void initState() {
//     super.initState();
//     fetchPOs();
//
//     controller.init();
//
//     controller.onOpenLatestUI = openLatestPo;
//     controller.onNextUI = openNextPo;
//     controller.onPreviousUI = openPreviousPo;
//     controller.onApproveUI = approveCurrentPo;
//     controller.onRejectUI = rejectCurrentPo;
//     controller.onCloseUI = closePdf;
//
//     controller.onOpenByIndexUI = (index) {
//       if (index < 0 || index >= poList.length) {
//         controller.speak("Invalid purchase order number");
//         return;
//       }
//       openPoByIndex(index);
//     };
//
//     controller.onOpenLatestUI = () {
//       if (poList.isEmpty) {
//         controller.speak("Purchase order list is empty");
//         return;
//       }
//       openLatestPo();
//     };
//
//   }
//
//   Future<void> openPoByIndex(int index) async {
//     if (index < 0 || index >= poList.length) return;
//
//     currentIndex = index;
//     final po = poList[index];
//
//     final file = await PoApiService()
//         .downloadPoPdf(po['Purchase_Order']);
//
//     controller.pdfOpen = true;
//
//     if (!mounted) return;
//
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (_) => PoPdfScreen(
//           file: file,
//           poNumber: po['Purchase_Order'],
//         ),
//       ),
//     );
//
//     controller.speak("Purchase order opened");
//   }
//
//
//   void openLatestPo() {
//     if (poList.isEmpty) return;
//     openPoByIndex(0);
//     controller.speak("Opening latest purchase order");
//   }
//
//   void openNextPo() {
//     if (currentIndex + 1 >= poList.length) return;
//     openPoByIndex(currentIndex + 1);
//     controller.speak("Opening next purchase order");
//   }
//
//   void openPreviousPo() {
//     if (currentIndex - 1 < 0) return;
//     openPoByIndex(currentIndex - 1);
//     controller.speak("Opening previous purchase order");
//   }
//
//   void approveCurrentPo() {
//     if (currentIndex < 0) return;
//     final po = poList[currentIndex];
//     print("Approved PO ${po['Purchase_Order']}");
//     controller.speak("Purchase order approved");
//   }
//
//   void rejectCurrentPo() {
//     if (currentIndex < 0) return;
//     final po = poList[currentIndex];
//     print("Rejected PO ${po['Purchase_Order']}");
//     controller.speak("Purchase order rejected");
//   }
//
//   void closePdf() {
//     if (Navigator.canPop(context)) {
//       Navigator.of(context).pop();
//     }
//
//     controller.pdfOpen = false; // ✅ IMPORTANT
//     controller.speak("Purchase order closed");
//   }
//
//
//   void fetchPOs() async {
//     final data = await PoApiService().getAllPOs();
//
//     if (AuthService.isLevel1()) {
//       poList = data.where((po) => po['Rel_status'] == "").toList();
//     } else if (AuthService.isLevel2()) {
//       poList = data.where((po) => po['Rel_status'] == "X").toList();
//     } else {
//       poList = data;
//     }
//
//     setState(() => loading = false);
//   }
//
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//
//       body: SafeArea(
//         child: Column(
//           children: [
//
//             buildTopHeader(
//               onMicPressed: controller.startMic,
//               onHomePressed: () {
//                 Navigator.pushAndRemoveUntil(
//                   context,
//                   MaterialPageRoute(builder: (_) => const DashboardPage()),
//                       (route) => false,
//                 );
//               },
//             ),
//
//             // ✅ PO LIST + DETAILS SECTION
//             Expanded(
//               child: Column(
//                 children: [
//
//                   // PO LIST
//                   Expanded(
//                     child: ListView.builder(
//                       itemCount: poList.length,
//                       itemBuilder: (context, index) {
//                         final po = poList[index];
//                         return poCard(po,index);
//                       },
//                     ),
//                   ),
//
//                   // PO DETAILS
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//
//
//   Widget poCard(dynamic po, int index) {
//     return GestureDetector(
//       onTap: () async {
//         currentIndex = index;
//
//         final file = await PoApiService()
//             .downloadPoPdf(po['Purchase_Order']);
//
//         controller.pdfOpen = true;
//
//         if (!mounted) return;
//
//         Navigator.push(
//           context,
//           MaterialPageRoute(
//             builder: (_) => PoPdfScreen(
//               file: file,
//               poNumber: po['Purchase_Order'],
//             ),
//           ),
//         );
//
//         controller.speak("Purchase order ${index + 1} opened");
//       },
//
//       child: Container(
//         margin: const EdgeInsets.all(10),
//         padding: const EdgeInsets.all(12),
//         // decoration: BoxDecoration(
//         //   color: Colors.orange.shade100,
//         //   borderRadius: BorderRadius.circular(16),
//         // ),
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(16),
//           gradient: const LinearGradient(
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//             colors: [
//               Color.fromARGB(255, 255, 250, 233), // light peach
//               Color.fromARGB(255, 253, 193, 133), // soft orange
//             ],
//           ),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black.withOpacity(0.08),
//               blurRadius: 8,
//               offset: const Offset(0, 4),
//             ),
//           ],
//         ),
//
//         child: Row(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//
//             /// 🔢 NUMBER CIRCLE (LIKE ANGULAR)
//             Container(
//               width: 28,
//               height: 28,
//               alignment: Alignment.center,
//               decoration: BoxDecoration(
//                 color: Colors.blue.shade400,
//                 shape: BoxShape.circle,
//               ),
//               child: Text(
//                 '${index + 1}',
//                 style: const TextStyle(
//                   color: Colors.white,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//             ),
//
//             const SizedBox(width: 12),
//
//             /// 📄 PO DETAILS
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   // Text("PO NO: ${po['Purchase_Order']}"),
//                   //Purchase Order Date Call
//                   Row(
//                     children: [
//                       Expanded(
//                         child: Text(
//                           "PO NO: ${po['Purchase_Order']}",
//                           style: const TextStyle(fontWeight: FontWeight.bold),
//                         ),
//                       ),
//                       Text(
//                         formatDate(po['Date'] ?? ""),
//                         style: const TextStyle(
//                           fontSize: 14,
//                           color: Colors.black,
//                           fontWeight: FontWeight.w500,
//                         ),
//                       ),
//                     ],
//                   ),
//
//                   Text("VENDOR: ${po['Name1']}"),
//                   Text("AMOUNT: ${po['Total_amount']} ${po['Currency_Key']}"),
//                   Text("Type: ${po['Purchasing_Doc_Type']}"),
//                   Text("Purchase Grp: ${po['Purchase_group_desc']}"),
//
//                   //Status Dot Call
//                   Row(
//                     children: [
//                       const Text("Status: "),
//                       buildStatusDots(po['Rel_status'] ?? ""),
//                     ],
//                   ),
//
//                 ],
//               ),
//             ),
//
//             // 🔴 AGING CHIP
//             // Chip(
//             //   label: const Text("Age"),
//             //   backgroundColor: Colors.redAccent,
//             //   labelStyle: const TextStyle(color: Colors.white),
//             // ),
//
//
//         Chip(
//               label: Text("$ageDays d"),
//                 backgroundColor: getAgeColor(ageDays),
//                 labelStyle: const TextStyle(
//                 color: Colors.white,
//                 fontWeight: FontWeight.bold,
//                 ),
//                 ),
//
//           ],
//         ),
//       ),
//     );
//   }
//
//   //Date Formate dd-mm-yyyy
//   String formatDate(String rawDate) {
//     // rawDate comes like: 20251208
//     if (rawDate.length != 8) return rawDate;
//
//     final year = rawDate.substring(0, 4);
//     final month = rawDate.substring(4, 6);
//     final day = rawDate.substring(6, 8);
//
//     return "$day-$month-$year";
//   }
//
//
//   //Dot UI
//   Widget buildStatusDots(String status) {
//     // Count how many X are present
//     final count = status.toUpperCase().split('').where((c) => c == 'X').length;
//
//     Color active = Colors.blue;
//     Color inactive = Colors.white;
//     Color border = Colors.grey.shade400;
//
//     return Row(
//       mainAxisSize: MainAxisSize.min,
//       children: [
//         Container(
//           width: 10,
//           height: 10,
//           decoration: BoxDecoration(
//             color: count >= 1 ? active : inactive,
//             shape: BoxShape.circle,
//             border: Border.all(color: border),
//           ),
//         ),
//         const SizedBox(width: 6),
//         Container(
//           width: 10,
//           height: 10,
//           decoration: BoxDecoration(
//             color: count >= 2 ? active : inactive,
//             shape: BoxShape.circle,
//             border: Border.all(color: border),
//           ),
//         ),
//       ],
//     );
//   }
//
//
//   Widget poDetails(dynamic po){
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text("Purchase Order :- ${po['Purchase_Order']}",
//             style: const TextStyle(fontWeight: FontWeight.bold)),
//
//         const SizedBox(height: 10),
//
//         Expanded(
//           child: Container(
//             width: double.infinity,
//             color: Colors.white,
//             child: const Center(
//               child: Text("PDF from SAP will appear here"),
//             ),
//           ),
//         ),
//
//         const SizedBox(height: 10),
//
//         Row(
//           children: [
//             Expanded(
//               child: ElevatedButton(
//                 style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
//                 onPressed: () {},
//                 child: const Text("Approve"),
//               ),
//             ),
//             const SizedBox(width: 10),
//             Expanded(
//               child: ElevatedButton(
//                 style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
//                 onPressed: () {},
//                 child: const Text("Reject"),
//               ),
//             ),
//           ],
//         )
//       ],
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:purchase_order_app/services/dashboard_page.dart';
import 'package:purchase_order_app/services/po_pdf_screen.dart';
import '../controllers/po_controller.dart';
import '../models/po_model.dart';
import '../screens/analytics_screen.dart';
import '../screens/po_chat_screen.dart';
import '../screens/po_delay_screen.dart';
import '../services/po_api_service.dart';
import '../widgets/top_header.dart';
import 'auth_service.dart';

class POListPage extends StatefulWidget {
  const POListPage({super.key});

  @override
  State<POListPage> createState() => _POListPageState();
}

class _POListPageState extends State<POListPage> {
  TextEditingController searchController = TextEditingController();
  String searchQuery = "";
  final PoController controller = PoController();

  PoModel? selectedPO;
  List<dynamic> poList = [];
  bool loading = true;
  int currentIndex = -1;
  bool isListening = false;

  // search new logic
  void filterPoLessThan(int amount) {
    setState(() {
      poList = poList.where((po) {
        final value = double.tryParse(po['Total_amount'].toString()) ?? 0;
        return value < amount;
      }).toList();
    });
  }

  void filterPoGreaterThan(int amount) {
    setState(() {
      poList = poList.where((po) {
        final value = double.tryParse(po['Total_amount'].toString()) ?? 0;
        return value > amount;
      }).toList();
    });
  }

  // search end new
  // -----------------------------
  // AGE LOGIC
  // -----------------------------
  int calculateAgeDays(String rawDate) {
    if (rawDate.length != 8) return 0;

    final year = int.parse(rawDate.substring(0, 4));
    final month = int.parse(rawDate.substring(4, 6));
    final day = int.parse(rawDate.substring(6, 8));

    final poDate = DateTime(year, month, day);
    final today = DateTime.now();

    return today.difference(poDate).inDays;
  }

  Color getAgeColor(int days) {
    if (days < 3) {
      return Colors.green;
    } else if (days <= 5) {
      return Colors.orange;
    } else {
      return Colors.red;
    }
  }

  // -----------------------------


  @override
  void initState() {
    super.initState();
    fetchPOs();

    controller.init();
    controller.onSttStatus = (status) {
      if (!mounted) return;

      setState(() {
        isListening = status == "listening";
      });
    };

    controller.onOpenByLast4UI = (last4) {
      final index = poList.indexWhere((po) {
        final poNumber = po['Purchase_Order'] ?? '';
        return poNumber.endsWith(last4);
      });

      if (index == -1) {
        controller.speak("No purchase order found ending with $last4");
        return;
      }

      openPoByIndex(index);
    };



    controller.onOpenLatestUI = openLatestPo;
    controller.onNextUI = openNextPo;
    controller.onPreviousUI = openPreviousPo;
    controller.onApproveUI = approveCurrentPo;
    controller.onRejectUI = rejectCurrentPo;
    controller.onCloseUI = closePdf;

    controller.onOpenByIndexUI = (index) {
      if (index < 0 || index >= poList.length) {
        controller.speak("Invalid purchase order number");
        return;
      }
      openPoByIndex(index);
    };
    // ⭐ ADD THIS SECTION HERE
    controller.onSearchUI = (text) {
      searchController.text = text;
      setState(() {
        searchQuery = text;
      });
    };

    controller.onClearSearchUI = () {
      searchController.clear();
      setState(() {
        searchQuery = "";
      });
    };

    controller.onAmountLessThanUI = (amount) {
      filterPoLessThan(amount);
    };

    controller.onAmountGreaterThanUI = (amount) {
      filterPoGreaterThan(amount);
    };
    controller.onResetFilterUI = () {
      setState(() {
        // searchController.clear();
        fetchPOs();
      });

      controller.speak("Showing all purchase orders");
    };
  }

  Future<void> openPoByIndex(int index) async {
    if (index < 0 || index >= poList.length) return;

    currentIndex = index;
    final po = poList[index];

    final file = await PoApiService().downloadPoPdf(po['Purchase_Order']);
    controller.pdfOpen = true;

    if (!mounted) return;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PoPdfScreen(
          file: file,
          poNumber: po['Purchase_Order'],
        ),
      ),
    );

    controller.speak("Purchase order opened");
  }

  void openLatestPo() {
    if (poList.isEmpty) return;
    openPoByIndex(0);
    controller.speak("Opening latest purchase order");
  }

  void openNextPo() {
    if (currentIndex + 1 >= poList.length) return;
    openPoByIndex(currentIndex + 1);
    controller.speak("Opening next purchase order");
  }

  void openPreviousPo() {
    if (currentIndex - 1 < 0) return;
    openPoByIndex(currentIndex - 1);
    controller.speak("Opening previous purchase order");
  }

  void approveCurrentPo() {
    if (currentIndex < 0) return;
    final po = poList[currentIndex];
    print("Approved PO ${po['Purchase_Order']}");
    controller.speak("Purchase order approved");
  }

  void rejectCurrentPo() {
    if (currentIndex < 0) return;
    final po = poList[currentIndex];
    print("Rejected PO ${po['Purchase_Order']}");
    controller.speak("Purchase order rejected");
  }

  void closePdf() {
    if (Navigator.canPop(context)) {
      Navigator.of(context).pop();
    }
    controller.pdfOpen = false;
    controller.speak("Purchase order closed");
  }

  // void fetchPOs() async {
  //   final data = await PoApiService().getAllPOs();
  //
  //   if (AuthService.isLevel1()) {
  //     poList = data.where((po) => po['Rel_status'] == "").toList();
  //   } else if (AuthService.isLevel2()) {
  //     poList = data.where((po) => po['Rel_status'] == "X").toList();
  //   } else {
  //     poList = data;
  //   }
  //
  //   setState(() => loading = false);
  // }

  // new
  int selectedTab = 0; // 0 = PO List, 1 = Clarifications
  List<dynamic> clarificationList = [];

// Modify fetchPOs to fetch both or based on tab
  void fetchPOs() async {
    setState(() => loading = true);

    // Fetch Standard POs
    final data = await PoApiService().getAllPOs();

    // Fetch Clarifications
    try {
      clarificationList = await PoApiService().getClarificationPOs();
    } catch (e) {
      print("Error fetching clarifications: $e");
    }

    if (AuthService.isLevel1()) {
      poList = data.where((po) => po['Rel_status'] == "").toList();
    } else if (AuthService.isLevel2()) {
      poList = data.where((po) => po['Rel_status'] == "X").toList();
    } else {
      poList = data;
    }

    setState(() => loading = false);
  }



  // @override
  // Widget build(BuildContext context) {
  //   return Scaffold(
  //     backgroundColor: Colors.white,
  //     body: SafeArea(
  //       child: Column(
  //         children: [
  //           buildTopHeader(
  //             onMicPressed: controller.startMic,
  //             onHomePressed: () {
  //               Navigator.pushAndRemoveUntil(
  //                 context,
  //                 MaterialPageRoute(builder: (_) => const DashboardPage()),
  //                     (route) => false,
  //               );
  //             }, isListening: isListening,
  //           ),
  //           Expanded(
  //             child: ListView.builder(
  //               itemCount: poList.length,
  //               itemBuilder: (context, index) {
  //                 final po = poList[index];
  //                 return poCard(po, index);
  //               },
  //             ),
  //           ),
  //         ],
  //       ),
  //     ),
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    // This line decides which data to show based on the tab clicked
    // final displayList = (selectedTab == 0) ? poList : clarificationList;
    final baseList = (selectedTab == 0) ? poList : clarificationList;

    final displayList = baseList.where((po) {
      final poNumber = (po['Purchase_Order'] ?? "").toString().toLowerCase();
      final vendor = (po['Name1'] ?? "").toString().toLowerCase();

      return poNumber.contains(searchQuery.toLowerCase()) ||
          vendor.contains(searchQuery.toLowerCase());
    }).toList();
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Updated Header Call
            // buildTopHeader(
            //   onMicPressed: controller.startMic,
            //   isListening: isListening,
            //   selectedTab: selectedTab, // Pass the current tab
            //   onTabChanged: (index) {    // Update state when tab clicked
            //     setState(() => selectedTab = index);
            //   },
            //   onHomePressed: () {
            //     Navigator.pushAndRemoveUntil(
            //       context,
            //       MaterialPageRoute(builder: (_) => const DashboardPage()),
            //           (route) => false,
            //     );
            //   },
            // ),

            buildTopHeader(
              onMicPressed: controller.startMic,
              clarificationCount: clarificationList.length,
              isListening: isListening,
              selectedTab: selectedTab,
              onTabChanged: (index) {
                setState(() => selectedTab = index);
              },
              onHomePressed: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const DashboardPage()),
                      (route) => false,
                );
              },

              // 👇 ADD THESE
              searchController: searchController,
              onSearchChanged: (value) {
                setState(() {
                  searchQuery = value;
                });
              },
            ),

            Expanded(
              child: loading
                  ? const Center(child: CircularProgressIndicator())
                  : ListView.builder(
                itemCount: displayList.length,
                itemBuilder: (context, index) {
                  final po = displayList[index];
                  return poCard(po, index); // This uses your existing poCard design
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget poCard(dynamic po, int index) {
    final ageDays = calculateAgeDays(po['Date'] ?? "");

    return GestureDetector(
      onTap: () async {
        currentIndex = index;

        final file =
        await PoApiService().downloadPoPdf(po['Purchase_Order']);

        controller.pdfOpen = true;

        if (!mounted) return;

        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => PoPdfScreen(
              file: file,
              poNumber: po['Purchase_Order'],
            ),
          ),
        );

        controller.speak("Purchase order ${index + 1} opened");
      },
      // child: Container(
      //   margin: const EdgeInsets.all(10),
      //   padding: const EdgeInsets.all(12),
      //   decoration: BoxDecoration(
      //     borderRadius: BorderRadius.circular(16),
      //     gradient: const LinearGradient(
      //       begin: Alignment.topLeft,
      //       end: Alignment.bottomRight,
      //       colors: [
      //         Color.fromARGB(255, 255, 250, 233),
      //         Color.fromARGB(255, 253, 193, 133),
      //       ],
      //     ),
      //     boxShadow: [
      //       BoxShadow(
      //         color: Colors.black.withOpacity(0.08),
      //         blurRadius: 8,
      //         offset: const Offset(0, 4),
      //       ),
      //     ],
      //   ),
      //   child: Row(
      //     crossAxisAlignment: CrossAxisAlignment.start,
      //     children: [
      //       Container(
      //         width: 28,
      //         height: 28,
      //         alignment: Alignment.center,
      //         decoration: BoxDecoration(
      //           color: Colors.blue.shade400,
      //           shape: BoxShape.circle,
      //         ),
      //         child: Text(
      //           '${index + 1}',
      //           style: const TextStyle(
      //               color: Colors.white, fontWeight: FontWeight.bold),
      //         ),
      //       ),
      //       const SizedBox(width: 12),
      //       Expanded(
      //         child: Column(
      //           crossAxisAlignment: CrossAxisAlignment.start,
      //           children: [
      //             Row(
      //               children: [
      //                 Expanded(
      //                   child: Text(
      //                     "PO NO: ${po['Purchase_Order']}",
      //                     style: const TextStyle(fontWeight: FontWeight.bold),
      //                   ),
      //                 ),
      //                 Text(formatDate(po['Date'] ?? "")),
      //               ],
      //             ),
      //             Text("VENDOR: ${po['Name1']}"),
      //             Text("AMOUNT: ${po['Total_amount']} ${po['Currency_Key']}"),
      //             Text("Type: ${po['Purchasing_Doc_Type']}"),
      //             Text("Purchase Grp: ${po['Purchase_group_desc']}"),
      //             Row(
      //               children: [
      //                 const Text("Status: "),
      //                 buildStatusDots(po['Rel_status'] ?? ""),
      //               ],
      //             ),
      //           ],
      //         ),
      //       ),
      //       Chip(
      //         label: Text("$ageDays Days"),
      //         backgroundColor: getAgeColor(ageDays),
      //         labelStyle: const TextStyle(
      //             color: Colors.white, fontWeight: FontWeight.bold),
      //       ),
      //     ],
      //   ),
      // ),
      child: Stack(
        children: [
          // Main card content
          Container(
            margin: const EdgeInsets.all(10),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color.fromARGB(255, 255, 241, 239),
                  Color.fromARGB(255, 255, 242, 240),
                ],
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 28,
                  height: 28,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: Colors.blue.shade400,
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    '${index + 1}',
                    style: const TextStyle(
                        color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Row(
                      //   children: [
                      //     Expanded(
                      //       child: Text(
                      //         "PO NO: ${po['Purchase_Order']}",
                      //         style: const TextStyle(fontWeight: FontWeight.bold),
                      //       ),
                      //     ),
                      //     Text(formatDate(po['Date'] ?? "")),
                      //   ],
                      // ),
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              "PO NO: ${po['Purchase_Order']}",
                              style: const TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ),

                          // 💬 Chat Icon
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => PoChatScreen(
                                    poNumber: po['Purchase_Order'],
                                    userId: po['Created_By'] ?? "USER", // your logged user
                                  ),
                                ),
                              );
                            },
                            child: Container(
                              margin: const EdgeInsets.only(right: 8),
                              padding: const EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                color: Colors.blue.shade50,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.chat_bubble_outline,
                                size: 18,
                                color: Colors.blue,
                              ),
                            ),
                          ),
                          // 🚨 Delay Icon
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => PoDelayScreen(
                                    poNumber: po['Purchase_Order'],
                                  ),
                                ),
                              );
                            },
                            child: Container(
                              padding: const EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                color: Colors.red.shade50,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.warning_amber_outlined,
                                size: 18,
                                color: Colors.red,
                              ),
                            ),
                          ),
                          //get Analytcs icon
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => AnalyticsScreen(
                                    poNumber: po['Purchase_Order'],
                                  ),
                                ),
                              );
                            },
                            child: Container(
                              margin: const EdgeInsets.only(right: 8),
                              padding: const EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                color: Colors.purple.shade50,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(Icons.analytics, size: 18, color: Colors.purple),
                            ),
                          ),

                          Text(formatDate(po['Date'] ?? "")),
                        ],
                      ),
                      Text("VENDOR: ${po['Name1']}"),
                      Text("AMOUNT: ${po['Total_amount']} ${po['Currency_Key']}"),
                      Text("Type: ${po['Purchasing_Doc_Type']}"),
                      Text("Purchase Grp: ${po['Purch_doc_desc']}"),
                      Text("PO Created By: ${po['POCreatedBy']}"),
                      Text("PR Created By: ${po['PRCreatedBy']}"),
                      Row(
                        children: [
                          const Text(""),
                          buildStatusDots(po['Rel_status'] ?? ""),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // ✅ Age chip fixed at bottom-right
          Positioned(
            bottom: 16,
            right: 16,
            child: Chip(
              label: Text("$ageDays D"),
              backgroundColor: getAgeColor(ageDays),
              labelStyle: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  String formatDate(String rawDate) {
    if (rawDate.length != 8) return rawDate;
    final year = rawDate.substring(0, 4);
    final month = rawDate.substring(4, 6);
    final day = rawDate.substring(6, 8);
    return "$day-$month-$year";
  }

  Widget buildStatusDots(String status) {
    final count =
        status.toUpperCase().split('').where((c) => c == 'X').length;

    return Row(
      children: [
        buildDot(count >= 1),
        const SizedBox(width: 6),
        buildDot(count >= 2),
      ],
    );
  }

  Widget buildDot(bool active) {
    return Container(
      width: 14,
      height: 14,
      decoration: BoxDecoration(
        color: active ? Colors.blue : Colors.white,
        shape: BoxShape.circle,
        border: Border.all(color: Colors.grey.shade400),
      ),
    );
  }
}
