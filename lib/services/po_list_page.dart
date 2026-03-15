// // import 'package:flutter/material.dart';
// // import 'package:purchase_order_app/services/dashboard_page.dart';
// // import 'package:purchase_order_app/services/po_pdf_screen.dart';
// // import '../controllers/po_controller.dart';
// // import '../models/po_model.dart';
// // import '../screens/analytics_screen.dart';
// // import '../screens/po_chat_screen.dart';
// // import '../screens/po_delay_screen.dart';
// // import '../screens/rejection_screen.dart';
// // import '../services/po_api_service.dart';
// // import '../widgets/top_header.dart';
// // import 'auth_service.dart';
// // import 'express_po_service.dart';
// // import 'package:google_fonts/google_fonts.dart';
// // import '../screens/login_page.dart';
// //
// // class POListPage extends StatefulWidget {
// //   const POListPage({super.key});
// //
// //   @override
// //   State<POListPage> createState() => _POListPageState();
// // }
// //
// // class _POListPageState extends State<POListPage> {
// //   TextEditingController searchController = TextEditingController();
// //   String searchQuery = "";
// //   final PoController controller = PoController();
// //
// //   PoModel? selectedPO;
// //   List<dynamic> poList = [];
// //   bool loading = true;
// //   int currentIndex = -1;
// //   bool isListening = false;
// //   //for express po
// //   List expressPOs = [];
// //   bool isSpeaking = false;
// //
// //   void loadExpressPOs() async {
// //
// //     expressPOs =
// //     await ExpressPoService().getExpressPOs();
// //
// //     print("EXPRESS POS:");
// //     print(expressPOs);
// //     setState(() {});
// //   }
// //
// //   // search new logic
// //   void filterPoLessThan(int amount) {
// //     setState(() {
// //       poList = poList.where((po) {
// //         final value = double.tryParse(po['Total_amount'].toString()) ?? 0;
// //         return value < amount;
// //       }).toList();
// //     });
// //   }
// //
// //   void filterPoGreaterThan(int amount) {
// //     setState(() {
// //       poList = poList.where((po) {
// //         final value = double.tryParse(po['Total_amount'].toString()) ?? 0;
// //         return value > amount;
// //       }).toList();
// //     });
// //   }
// //
// //   // search end new
// //   // -----------------------------
// //   // AGE LOGIC
// //   // -----------------------------
// //   int calculateAgeDays(String rawDate) {
// //     if (rawDate.length != 8) return 0;
// //
// //     final year = int.parse(rawDate.substring(0, 4));
// //     final month = int.parse(rawDate.substring(4, 6));
// //     final day = int.parse(rawDate.substring(6, 8));
// //
// //     final poDate = DateTime(year, month, day);
// //     final today = DateTime.now();
// //
// //     return today.difference(poDate).inDays;
// //   }
// //
// //   Color getAgeColor(int days) {
// //     if (days < 3) {
// //       return Colors.green;
// //     } else if (days <= 5) {
// //       return Colors.orange;
// //     } else {
// //       return Colors.red;
// //     }
// //   }
// //
// //   // -----------------------------
// //
// //
// //   @override
// //   void initState() {
// //     super.initState();
// //     fetchPOs();
// //
// //     controller.init();
// //     controller.onSttStatus = (status) {
// //       if (!mounted) return;
// //
// //       setState(() {
// //         isListening = status == "listening";
// //       });
// //     };
// //
// //     controller.onOpenByLast4UI = (last4) {
// //       final index = poList.indexWhere((po) {
// //         final poNumber = po['Purchase_Order'] ?? '';
// //         return poNumber.endsWith(last4);
// //       });
// //
// //       if (index == -1) {
// //         controller.speak("No purchase order found ending with $last4");
// //         return;
// //       }
// //
// //       openPoByIndex(index);
// //     };
// //
// //     // analytics controller
// //     controller.onAnalyticsByIndexUI = (index) {
// //
// //       final po = poList[index];
// //
// //       Navigator.push(
// //         context,
// //         MaterialPageRoute(
// //           builder: (_) => AnalyticsScreen(
// //             poNumber: po['Purchase_Order'],
// //           ),
// //         ),
// //       );
// //     };
// //
// //     controller.onAnalyticsByLast4UI = (last4) {
// //
// //       final po = poList.firstWhere(
// //             (p) => p['Purchase_Order'].toString().endsWith(last4),
// //         orElse: () => null,
// //       );
// //
// //       if (po != null) {
// //         Navigator.push(
// //           context,
// //           MaterialPageRoute(
// //             builder: (_) => AnalyticsScreen(
// //               poNumber: po['Purchase_Order'],
// //             ),
// //           ),
// //         );
// //       }
// //     };
// //
// //
// //
// //     controller.onOpenLatestUI = openLatestPo;
// //     controller.onNextUI = openNextPo;
// //     controller.onPreviousUI = openPreviousPo;
// //     // controller.onApproveUI = approveCurrentPo;
// //     // controller.onRejectUI = rejectCurrentPo;
// //     controller.onApproveUI = () {
// //       approveCurrentPo();
// //     };
// //
// //     controller.onRejectUI = () {
// //       rejectCurrentPo();
// //     };
// //     controller.onCloseUI = closePdf;
// //
// //     controller.onOpenByIndexUI = (index) {
// //       if (index < 0 || index >= poList.length) {
// //         controller.speak("Invalid purchase order number");
// //         return;
// //       }
// //       openPoByIndex(index);
// //     };
// //     // ⭐ ADD THIS SECTION HERE
// //     controller.onSearchUI = (text) {
// //       searchController.text = text;
// //       setState(() {
// //         searchQuery = text;
// //       });
// //     };
// //
// //     controller.onClearSearchUI = () {
// //       searchController.clear();
// //       setState(() {
// //         searchQuery = "";
// //       });
// //     };
// //
// //     controller.onAmountLessThanUI = (amount) {
// //       filterPoLessThan(amount);
// //     };
// //
// //     controller.onAmountGreaterThanUI = (amount) {
// //       filterPoGreaterThan(amount);
// //     };
// //     controller.onResetFilterUI = () {
// //       setState(() {
// //         // searchController.clear();
// //         fetchPOs();
// //       });
// //
// //       controller.speak("Showing all purchase orders");
// //     };
// //   }
// //
// //   Future<void> openPoByIndex(int index) async {
// //     if (index < 0 || index >= poList.length) return;
// //
// //     currentIndex = index;
// //     final po = poList[index];
// //
// //     final file = await PoApiService().downloadPoPdf(po['Purchase_Order']);
// //     controller.pdfOpen = true;
// //
// //     if (!mounted) return;
// //
// //     Navigator.push(
// //       context,
// //       MaterialPageRoute(
// //         builder: (_) => PoPdfScreen(
// //           file: file,
// //           poNumber: po['Purchase_Order'],
// //         ),
// //       ),
// //     );
// //
// //     controller.speak("Purchase order opened");
// //   }
// //
// // //sr-120326
// // //   void logout() async {
// // //     await AuthService.logout(); // clear token/session if you have
// // //
// // //     Navigator.pushAndRemoveUntil(
// // //       context,
// // //       MaterialPageRoute(builder: (_) => const LoginPage()),
// // //           (route) => false,
// // //     );
// // //   }
// //
// //   //sr-120326
// //   void logout() {
// //     AuthService.logout();
// //
// //     Navigator.pushAndRemoveUntil(
// //       context,
// //       MaterialPageRoute(builder: (_) => const LoginPage()),
// //           (route) => false,
// //     );
// //   }
// //
// //   void openLatestPo() {
// //     if (poList.isEmpty) return;
// //     openPoByIndex(0);
// //     controller.speak("Opening latest purchase order");
// //   }
// //
// //   void openNextPo() {
// //     if (currentIndex + 1 >= poList.length) return;
// //     openPoByIndex(currentIndex + 1);
// //     controller.speak("Opening next purchase order");
// //   }
// //
// //   void openPreviousPo() {
// //     if (currentIndex - 1 < 0) return;
// //     openPoByIndex(currentIndex - 1);
// //     controller.speak("Opening previous purchase order");
// //   }
// //   String speakDigits(String number) {
// //     return number.split('').join(' ');
// //   }
// //
// //
// //   // void approveCurrentPo() {
// //   //   if (currentIndex < 0) return;
// //   //   final po = poList[currentIndex];
// //   //   print("Approved PO ${po['Purchase_Order']}");
// //   //   controller.speak("Purchase order approved");
// //   // }
// //   void approveCurrentPo() async {
// //     if (currentIndex < 0) return;
// //
// //     final po = poList[currentIndex];
// //     final poNumber = po['Purchase_Order'];
// //
// //     try {
// //       final service = PoApiService();
// //       final csrf = await service.getCsrfToken();
// //
// //       final payload = {
// //         "Purchase_Order": poNumber,
// //         "Rel_ind": "G",
// //         "Rel_status": "A1",
// //         "Action": "approved"
// //       };
// //
// //       await service.updatePoRecord(
// //         poNumber: poNumber,
// //         data: payload,
// //         csrfToken: csrf['token']!,
// //         cookie: csrf['cookie']!,
// //       );
// //
// //       controller.speak("Purchase order approved");
// //
// //       if (Navigator.canPop(context)) {
// //         Navigator.pop(context);
// //       }
// //       /// ⭐ REFRESH PO LIST
// //       fetchPOs();
// //
// //     } catch (e) {
// //       controller.speak("Approval failed");
// //     }
// //   }
// //
// //   // void rejectCurrentPo() {
// //   //   if (currentIndex < 0) return;
// //   //   final po = poList[currentIndex];
// //   //   print("Rejected PO ${po['Purchase_Order']}");
// //   //   controller.speak("Purchase order rejected");
// //   // }
// //
// //   void rejectCurrentPo() async {
// //     if (currentIndex < 0) return;
// //
// //     final po = poList[currentIndex];
// //     final poNumber = po['Purchase_Order'];
// //
// //     try {
// //       final service = PoApiService();
// //       final csrf = await service.getCsrfToken();
// //
// //       final payload = {
// //         "Purchase_Order": poNumber,
// //         "Rel_ind": "R",
// //         "Rel_status": "RJ",
// //         "Action": "reject"
// //       };
// //
// //       await service.updatePoRecord(
// //         poNumber: poNumber,
// //         data: payload,
// //         csrfToken: csrf['token']!,
// //         cookie: csrf['cookie']!,
// //       );
// //
// //       controller.speak("Purchase order rejected");
// //
// //       if (Navigator.canPop(context)) {
// //         Navigator.pop(context);
// //       }
// //       /// ⭐ REFRESH PO LIST
// //       fetchPOs();
// //
// //     } catch (e) {
// //       controller.speak("Rejection failed");
// //     }
// //   }
// //
// //   void closePdf() {
// //     if (Navigator.canPop(context)) {
// //       Navigator.of(context).pop();
// //     }
// //     controller.pdfOpen = false;
// //     controller.speak("Purchase order closed");
// //   }
// //
// //   // void fetchPOs() async {
// //   //   final data = await PoApiService().getAllPOs();
// //   //
// //   //   if (AuthService.isLevel1()) {
// //   //     poList = data.where((po) => po['Rel_status'] == "").toList();
// //   //   } else if (AuthService.isLevel2()) {
// //   //     poList = data.where((po) => po['Rel_status'] == "X").toList();
// //   //   } else {
// //   //     poList = data;
// //   //   }
// //   //
// //   //   setState(() => loading = false);
// //   // }
// //
// //   // new
// //   int selectedTab = 0; // 0 = PO List, 1 = Clarifications
// //   List<dynamic> clarificationList = [];
// //
// // // Modify fetchPOs to fetch both or based on tab
// // //   void fetchPOs() async {
// // //     setState(() => loading = true);
// // //
// // //     // Fetch Standard POs
// // //     final data = await PoApiService().getAllPOs();
// // //
// // //     // Fetch Clarifications
// // //     try {
// // //       clarificationList = await PoApiService().getClarificationPOs();
// // //     } catch (e) {
// // //       print("Error fetching clarifications: $e");
// // //     }
// // //
// // //     if (AuthService.isLevel1()) {
// // //       poList = data.where((po) => po['Rel_status'] == "").toList();
// // //     } else if (AuthService.isLevel2()) {
// // //       poList = data.where((po) => po['Rel_status'] == "X").toList();
// // //     } else {
// // //       poList = data;
// // //     }
// // //
// // //     setState(() => loading = false);
// // //   }
// //
// //
// //   void fetchPOs() async {
// //
// //     setState(() => loading = true);
// //
// //     final results = await Future.wait([
// //       PoApiService().getAllPOs(),
// //       ExpressPoService().getExpressPOs(),
// //       PoApiService().getClarificationPOs(),
// //     ]);
// //
// //     final poData = results[0];
// //     expressPOs = results[1];
// //     clarificationList = results[2];
// //
// //     print("ALL POS: ${poData.length}");
// //     print("EXPRESS POS: $expressPOs");
// //     print("CLARIFICATIONS: ${clarificationList.length}");
// //
// //     if (AuthService.isLevel1()) {
// //       poList = poData.where((po) => po['Rel_status'] == "").toList();
// //     }
// //     else if (AuthService.isLevel2()) {
// //       poList = poData.where((po) => po['Rel_status'] == "X").toList();
// //     }
// //     else {
// //       poList = poData;
// //     }
// //
// //     poList.sort((a, b) {
// //       final aExpress = expressPOs.any(
// //               (e) => e["Ebeln"].toString() == a["Purchase_Order"].toString());
// //
// //       final bExpress = expressPOs.any(
// //               (e) => e["Ebeln"].toString() == b["Purchase_Order"].toString());
// //
// //       if (aExpress && !bExpress) return -1;
// //       if (!aExpress && bExpress) return 1;
// //       return 0;
// //     });
// //
// //     setState(() {
// //       loading = false;
// //     });
// //   }
// //
// //
// //   // @override
// //   // Widget build(BuildContext context) {
// //   //   return Scaffold(
// //   //     backgroundColor: Colors.white,
// //   //     body: SafeArea(
// //   //       child: Column(
// //   //         children: [
// //   //           buildTopHeader(
// //   //             onMicPressed: controller.startMic,
// //   //             onHomePressed: () {
// //   //               Navigator.pushAndRemoveUntil(
// //   //                 context,
// //   //                 MaterialPageRoute(builder: (_) => const DashboardPage()),
// //   //                     (route) => false,
// //   //               );
// //   //             }, isListening: isListening,
// //   //           ),
// //   //           Expanded(
// //   //             child: ListView.builder(
// //   //               itemCount: poList.length,
// //   //               itemBuilder: (context, index) {
// //   //                 final po = poList[index];
// //   //                 return poCard(po, index);
// //   //               },
// //   //             ),
// //   //           ),
// //   //         ],
// //   //       ),
// //   //     ),
// //   //   );
// //   // }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     // This line decides which data to show based on the tab clicked
// //     // final displayList = (selectedTab == 0) ? poList : clarificationList;
// //     final baseList = (selectedTab == 0) ? poList : clarificationList;
// //
// //     final displayList = baseList.where((po) {
// //       final poNumber = (po['Purchase_Order'] ?? "").toString().toLowerCase();
// //       final vendor = (po['Name1'] ?? "").toString().toLowerCase();
// //
// //       return poNumber.contains(searchQuery.toLowerCase()) ||
// //           vendor.contains(searchQuery.toLowerCase());
// //     }).toList();
// //     return Scaffold(
// //       backgroundColor: Colors.white,
// //       body: SafeArea(
// //         child: Column(
// //           children: [
// //             // Updated Header Call
// //             // buildTopHeader(
// //             //   onMicPressed: controller.startMic,
// //             //   isListening: isListening,
// //             //   selectedTab: selectedTab, // Pass the current tab
// //             //   onTabChanged: (index) {    // Update state when tab clicked
// //             //     setState(() => selectedTab = index);
// //             //   },
// //             //   onHomePressed: () {
// //             //     Navigator.pushAndRemoveUntil(
// //             //       context,
// //             //       MaterialPageRoute(builder: (_) => const DashboardPage()),
// //             //           (route) => false,
// //             //     );
// //             //   },
// //             // ),
// //
// //             // buildTopHeader(
// //             //   onMicPressed: controller.startMic,
// //             //   clarificationCount: clarificationList.length,
// //             //   isListening: isListening,
// //             //   selectedTab: selectedTab,
// //             //   onTabChanged: (index) {
// //             //     setState(() => selectedTab = index);
// //             //   },
// //             //   onHomePressed: () {
// //             //     Navigator.pushAndRemoveUntil(
// //             //       context,
// //             //       MaterialPageRoute(builder: (_) => const DashboardPage()),
// //             //           (route) => false,
// //             //     );
// //             //   },
// //             //
// //             //   // 👇 ADD THESE
// //             //   searchController: searchController,
// //             //   onSearchChanged: (value) {
// //             //     setState(() {
// //             //       searchQuery = value;
// //             //     });
// //             //   },
// //             // ),
// //
// //             //buildTopHeader(
// //             buildTopHeader(
// //               context,
// //               onMicPressed: controller.startMic,
// //               clarificationCount: clarificationList.length,
// //               isListening: isListening,
// //               selectedTab: selectedTab,
// //
// //               onTabChanged: (index) {
// //                 setState(() => selectedTab = index);
// //               },
// //
// //               onHomePressed: () {
// //                 Navigator.pushAndRemoveUntil(
// //                   context,
// //                   MaterialPageRoute(builder: (_) => const DashboardPage()),
// //                       (route) => false,
// //                 );
// //               },
// //
// //               // ⭐ ADD THIS
// //               onLogout: logout,
// //
// //               searchController: searchController,
// //
// //               onSearchChanged: (value) {
// //                 setState(() {
// //                   searchQuery = value;
// //                 });
// //               },
// //             ),
// //
// //             Expanded(
// //               child: loading
// //                   ? const Center(child: CircularProgressIndicator())
// //                   : ListView.builder(
// //                 itemCount: displayList.length,
// //                 itemBuilder: (context, index) {
// //                   final po = displayList[index];
// //                   return poCard(po, index); // This uses your existing poCard design
// //                 },
// //               ),
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// //
// //   Widget poCard(dynamic po, int index) {
// //     final ageDays = calculateAgeDays(po['Date'] ?? "");
// //     final isExpress = expressPOs.any((e) =>
// //     e["Ebeln"].toString() ==
// //         po['Purchase_Order'].toString());
// //
// //     print("PO ${po['Purchase_Order']} EXPRESS = $isExpress");
// //
// //     return GestureDetector(
// //       onTap: () async {
// //         currentIndex = index;
// //
// //         final file =
// //         await PoApiService().downloadPoPdf(po['Purchase_Order']);
// //
// //         controller.pdfOpen = true;
// //
// //         if (!mounted) return;
// //
// //         Navigator.push(
// //           context,
// //           MaterialPageRoute(
// //             builder: (_) => PoPdfScreen(
// //               file: file,
// //               poNumber: po['Purchase_Order'],
// //             ),
// //           ),
// //         );
// //
// //         final poNumber = po['Purchase_Order'].toString(); // get last 4 digits
// //         final last4 = poNumber.substring(poNumber.length - 4);
// //         final speechDigits = speakDigits(last4);
// //
// //         final vendor = po['Name1'];
// //         final amount = po['Total_amount'];
// //         final currency = po['Currency_Key'];
// //         final date = formatDate(po['Date'] ?? "");
// //
// //         final speech =
// //             "Purchase order ending with $speechDigits. "
// //             "Date $date. "
// //             "Vendor $vendor. "
// //             "Amount $amount $currency.";
// //
// //         controller.speak(speech);
// //         // controller.speak("Purchase order ${index + 1} opened");
// //       },
// //       // child: Container(
// //       //   margin: const EdgeInsets.all(10),
// //       //   padding: const EdgeInsets.all(12),
// //       //   decoration: BoxDecoration(
// //       //     borderRadius: BorderRadius.circular(16),
// //       //     gradient: const LinearGradient(
// //       //       begin: Alignment.topLeft,
// //       //       end: Alignment.bottomRight,
// //       //       colors: [
// //       //         Color.fromARGB(255, 255, 250, 233),
// //       //         Color.fromARGB(255, 253, 193, 133),
// //       //       ],
// //       //     ),
// //       //     boxShadow: [
// //       //       BoxShadow(
// //       //         color: Colors.black.withOpacity(0.08),
// //       //         blurRadius: 8,
// //       //         offset: const Offset(0, 4),
// //       //       ),
// //       //     ],
// //       //   ),
// //       //   child: Row(
// //       //     crossAxisAlignment: CrossAxisAlignment.start,
// //       //     children: [
// //       //       Container(
// //       //         width: 28,
// //       //         height: 28,
// //       //         alignment: Alignment.center,
// //       //         decoration: BoxDecoration(
// //       //           color: Colors.blue.shade400,
// //       //           shape: BoxShape.circle,
// //       //         ),
// //       //         child: Text(
// //       //           '${index + 1}',
// //       //           style: const TextStyle(
// //       //               color: Colors.white, fontWeight: FontWeight.bold),
// //       //         ),
// //       //       ),
// //       //       const SizedBox(width: 12),
// //       //       Expanded(
// //       //         child: Column(
// //       //           crossAxisAlignment: CrossAxisAlignment.start,
// //       //           children: [
// //       //             Row(
// //       //               children: [
// //       //                 Expanded(
// //       //                   child: Text(
// //       //                     "PO NO: ${po['Purchase_Order']}",
// //       //                     style: const TextStyle(fontWeight: FontWeight.bold),
// //       //                   ),
// //       //                 ),
// //       //                 Text(formatDate(po['Date'] ?? "")),
// //       //               ],
// //       //             ),
// //       //             Text("VENDOR: ${po['Name1']}"),
// //       //             Text("AMOUNT: ${po['Total_amount']} ${po['Currency_Key']}"),
// //       //             Text("Type: ${po['Purchasing_Doc_Type']}"),
// //       //             Text("Purchase Grp: ${po['Purchase_group_desc']}"),
// //       //             Row(
// //       //               children: [
// //       //                 const Text("Status: "),
// //       //                 buildStatusDots(po['Rel_status'] ?? ""),
// //       //               ],
// //       //             ),
// //       //           ],
// //       //         ),
// //       //       ),
// //       //       Chip(
// //       //         label: Text("$ageDays Days"),
// //       //         backgroundColor: getAgeColor(ageDays),
// //       //         labelStyle: const TextStyle(
// //       //             color: Colors.white, fontWeight: FontWeight.bold),
// //       //       ),
// //       //     ],
// //       //   ),
// //       // ),
// //       child: Stack(
// //         children: [
// //           // Main card content
// //           Container(
// //             margin: const EdgeInsets.all(10),
// //             padding: const EdgeInsets.all(12),
// //             decoration: BoxDecoration(
// //               borderRadius: BorderRadius.circular(16),
// //
// //              color: Colors.white.withOpacity(1), // transparent grey
// //               border: Border.all(
// //                 color: const Color(0xFF7CC6FF), // sky blue border
// //                 width: 1.5,
// //               ),
// //               boxShadow: [
// //                 BoxShadow(
// //                   color: Colors.black.withOpacity(0.08),
// //                   blurRadius: 8,
// //                   offset: const Offset(0, 4),
// //                 ),
// //               ],
// //             ),
// //             child: Row(
// //               crossAxisAlignment: CrossAxisAlignment.start,
// //               children: [
// //                 Container(
// //                   width: 28,
// //                   height: 28,
// //                   alignment: Alignment.center,
// //                   decoration: BoxDecoration(
// //                     color: Colors.blue.shade400,
// //                     shape: BoxShape.circle,
// //                   ),
// //                   child: Text(
// //                     '${index + 1}',
// //                     style: const TextStyle(
// //                         color: Colors.white, fontWeight: FontWeight.bold),
// //                   ),
// //                 ),
// //                 const SizedBox(width: 12),
// //                 Expanded(
// //                   child: Column(
// //                     crossAxisAlignment: CrossAxisAlignment.start,
// //                     children: [
// //                       // Row(
// //                       //   children: [
// //                       //     Expanded(
// //                       //       child: Text(
// //                       //         "PO NO: ${po['Purchase_Order']}",
// //                       //         style: const TextStyle(fontWeight: FontWeight.bold),
// //                       //       ),
// //                       //     ),
// //                       //     Text(formatDate(po['Date'] ?? "")),
// //                       //   ],
// //                       // ),
// //                       Row(
// //                         children: [
// //                           Expanded(
// //                             child:
// //                             Text(
// //                               "PO NO: ${po['Purchase_Order']}",
// //                               style: GoogleFonts.inter(
// //                                 fontWeight: FontWeight.bold,
// //                                 fontSize: 15,
// //                                 color: Colors.black87,
// //                               ),
// //                             ),
// //                           ),
// //                           // ⚡ EXPRESS BUTTON (ADMIN ONLY)
// //                           if (AuthService.isAdmin())
// //                             GestureDetector(
// //                               onTap: () async {
// //
// //                                 await ExpressPoService().markExpressPO(
// //                                   po['Purchase_Order'],
// //                                   "Marked from mobile app",
// //                                 );
// //
// //                                 loadExpressPOs(); // refresh express list
// //
// //                                 ScaffoldMessenger.of(context).showSnackBar(
// //                                   const SnackBar(content: Text("PO marked as EXPRESS")),
// //                                 );
// //                               },
// //                               child: Container(
// //                                 margin: const EdgeInsets.only(right: 8),
// //                                 padding: const EdgeInsets.all(6),
// //                                 decoration: BoxDecoration(
// //                                   color: Colors.orange.shade50,
// //                                   shape: BoxShape.circle,
// //                                 ),
// //                                 child: const Icon(
// //                                   Icons.flash_on,
// //                                   size: 18,
// //                                   color: Colors.orange,
// //                                 ),
// //                               ),
// //                             ),
// //                           // // 🔊 Speak PO Details Icon
// //
// //
// //                           // Text(formatDate(po['Date'] ?? "")),
// //                           Text(
// //                             (formatDate(po['Date'] ?? "")),
// //                             style: GoogleFonts.inter(
// //                               fontSize: 12,
// //                               fontWeight: FontWeight.bold,
// //                               color: Colors.grey[800],
// //                             ),
// //                           ),
// //                         ],
// //                       ),
// //                       // Text("VENDOR: ${po['Name1']}"),
// //                       Text(
// //                         "VENDOR: ${po['Name1']}",
// //                         style: GoogleFonts.inter(
// //                           fontSize: 12,
// //                           fontWeight: FontWeight.bold,
// //                           color: Colors.grey[800],
// //                         ),
// //                       ),
// //                       // Text("AMOUNT: ${po['Total_amount']} ${po['Currency_Key']}"),
// //                       Text(
// //                         "AMOUNT: ${po['Total_amount']}  ${po['Currency_Key']}",
// //                         style: GoogleFonts.inter(
// //                           fontSize: 12,
// //                           fontWeight: FontWeight.bold,
// //                           color: Colors.grey[800],
// //                         )
// //                       ),
// //                       // Text("Type: ${po['Purchasing_Doc_Type']}"),
// //                       Text(
// //                           "Type: ${po['Purchasing_Doc_Type']}",
// //                           style: GoogleFonts.inter(
// //                             fontSize: 12,
// //                             color: Colors.grey[800],
// //                           )
// //                       ),
// //                       // Text("Purchase Grp: ${po['Purch_doc_desc']}"),
// //                       Text(
// //                           "Purchase Grp: ${po['Purch_doc_desc']}",
// //                           style: GoogleFonts.inter(
// //                             fontSize: 12,
// //                             color: Colors.grey[800],
// //                           )
// //                       ),
// //                       // Text("PO Created By: ${po['POCreatedBy']}"),
// //                       Text(
// //                           "PO Created By: ${po['POCreatedBy']}",
// //                           style: GoogleFonts.inter(
// //                             fontSize: 12,
// //                             color: Colors.grey[800],
// //                           )
// //                       ),
// //                       // Text("PR Created By: ${po['PRCreatedBy']}"),
// //                       Text(
// //                           "PR Created By: ${po['PRCreatedBy']}",
// //                           style: GoogleFonts.inter(
// //                             fontSize: 12,
// //                             color: Colors.grey[800],
// //                           )
// //                       ),
// //                       // Row(
// //                       //   children: [
// //                       //     const Text(""),
// //                       //     buildStatusDots(po['Rel_status'] ?? ""),
// //                       //   ],
// //                       // ),
// //                       Row(
// //                         children: [
// //
// //                       // Status dots
// //                       buildStatusDots(po['Rel_status'] ?? ""),
// //                           const SizedBox(width: 14),
// //
// //                           // 🔊 Speak PO Details Icon
// //                           GestureDetector(
// //                             onTap: () {
// //                               if (isSpeaking) {
// //                                 controller.stopSpeaking();   // 🔴 stop speech
// //                                 setState(() {
// //                                   isSpeaking = false;
// //                                 });
// //                                 return;
// //                               }
// //
// //                               final poNumber = po['Purchase_Order'].toString(); // get last 4 digits
// //                               final last4 = poNumber.substring(poNumber.length - 4);
// //                               final speechDigits = speakDigits(last4);
// //
// //                               final vendor = po['Name1'];
// //                               final amount = po['Total_amount'];
// //                               final currency = po['Currency_Key'];
// //                               final date = formatDate(po['Date'] ?? "");
// //
// //                               final speech =
// //                                   "Purchase order ending with $speechDigits. "
// //                                   "Date $date. "
// //                                   "Vendor $vendor. "
// //                                   "Amount $amount $currency.";
// //
// //                               controller.speak(speech);
// //                               setState(() {
// //                                 isSpeaking = true;
// //                               });
// //
// //                             },
// //                             child: Container(
// //                               margin: const EdgeInsets.only(right: 8),
// //                               padding: const EdgeInsets.all(6),
// //                               decoration: BoxDecoration(
// //                                 color: Colors.green.shade50,
// //                                 shape: BoxShape.circle,
// //                               ),
// //                               child: const Icon(
// //                                 Icons.volume_up,
// //                                 size: 18,
// //                                 color: Colors.green,
// //                               ),
// //                             ),
// //                           ),
// //
// //                           // 💬 Chat Icon
// //                           GestureDetector(
// //                             onTap: () {
// //                               Navigator.push(
// //                                 context,
// //                                 MaterialPageRoute(
// //                                   builder: (_) => PoChatScreen(
// //                                     poNumber: po['Purchase_Order'],
// //                                     userId: po['Created_By'] ?? "USER", // your logged user
// //                                   ),
// //                                 ),
// //                               );
// //                             },
// //                             child: Container(
// //                               margin: const EdgeInsets.only(right: 8),
// //                               padding: const EdgeInsets.all(6),
// //                               decoration: BoxDecoration(
// //                                 color: Colors.blue.shade50,
// //                                 shape: BoxShape.circle,
// //                               ),
// //                               child: const Icon(
// //                                 Icons.chat_bubble_outline,
// //                                 size: 18,
// //                                 color: Colors.blue,
// //                               ),
// //                             ),
// //                           ),
// //                           // 🚨 Delay Icon
// //                           GestureDetector(
// //                             onTap: () {
// //                               Navigator.push(
// //                                 context,
// //                                 MaterialPageRoute(
// //                                   builder: (_) => PoDelayScreen(
// //                                     poNumber: po['Purchase_Order'],
// //                                   ),
// //                                 ),
// //                               );
// //                             },
// //                             child: Container(
// //                               padding: const EdgeInsets.all(6),
// //                               decoration: BoxDecoration(
// //                                 color: Colors.red.shade50,
// //                                 shape: BoxShape.circle,
// //                               ),
// //                               child: const Icon(
// //                                 Icons.pending_actions,
// //                                 size: 18,
// //                                 color: Colors.red,
// //                               ),
// //                             ),
// //                           ),
// //                           //get rejection icon
// //                           GestureDetector(
// //                             onTap: () {
// //
// //                               Navigator.push(
// //                                 context,
// //                                 MaterialPageRoute(
// //                                   builder: (_) => RejectionScreen(
// //                                     poNumber: po['Purchase_Order'],
// //                                   ),
// //                                 ),
// //                               );
// //
// //                             },
// //                             child: Container(
// //                               margin: const EdgeInsets.only(right: 8),
// //                               padding: const EdgeInsets.all(6),
// //
// //                               decoration: BoxDecoration(
// //                                 color: Colors.red.shade50,
// //                                 shape: BoxShape.circle,
// //                               ),
// //
// //                               child: const Icon(
// //                                 Icons.cancel_outlined,
// //                                 size: 18,
// //                                 color: Colors.red,
// //                               ),
// //                             ),
// //                           ),
// //                           //get Analytcs icon
// //                           GestureDetector(
// //                             onTap: () {
// //                               Navigator.push(
// //                                 context,
// //                                 MaterialPageRoute(
// //                                   builder: (_) => AnalyticsScreen(
// //                                     poNumber: po['Purchase_Order'],
// //                                   ),
// //                                 ),
// //                               );
// //                             },
// //                             child: Container(
// //                               margin: const EdgeInsets.only(right: 8),
// //                               padding: const EdgeInsets.all(6),
// //                               decoration: BoxDecoration(
// //                                 color: Colors.purple.shade50,
// //                                 shape: BoxShape.circle,
// //                               ),
// //                               child: const Icon(Icons.analytics, size: 18, color: Colors.purple),
// //                             ),
// //                           ),
// //
// //                         ],
// //                       )
// //                     ],
// //                   ),
// //                 ),
// //               ],
// //             ),
// //           ),
// //           /// ⚡ EXPRESS BADGE (NOW ABOVE CARD)
// //           if (isExpress)
// //             Positioned(
// //               top: 4,
// //               right: 14,
// //               child: Container(
// //                 padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
// //                 decoration: BoxDecoration(
// //                   color: Colors.orange,
// //                   borderRadius: BorderRadius.circular(6),
// //                 ),
// //                 child: const Text(
// //                   "⚡ EXPRESS",
// //                   style: TextStyle(
// //                     color: Colors.white,
// //                     fontSize: 12,
// //                     fontWeight: FontWeight.bold,
// //                   ),
// //                 ),
// //               ),
// //             ),
// //
// //           // ✅ Age chip fixed at bottom-right
// //           // Positioned(
// //           //   bottom: 16,
// //           //   right: 16,
// //           //   child: Chip(
// //           //     label: Text("$ageDays D"),
// //           //     backgroundColor: getAgeColor(ageDays),
// //           //     labelStyle: const TextStyle(
// //           //       color: Colors.white,
// //           //       fontWeight: FontWeight.bold,
// //           //     ),
// //           //   ),
// //           // ),
// //           Positioned(
// //             bottom: 5,
// //             right: 10,
// //             child: Chip(
// //               label: Text(
// //                 "$ageDays D",
// //                 style: GoogleFonts.inter(
// //                   color: Colors.white,
// //                   fontWeight: FontWeight.bold,
// //                   fontSize: 12,
// //                 ),
// //               ),
// //               backgroundColor: getAgeColor(ageDays),
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// //
// //   String formatDate(String rawDate) {
// //     if (rawDate.length != 8) return rawDate;
// //     final year = rawDate.substring(0, 4);
// //     final month = rawDate.substring(4, 6);
// //     final day = rawDate.substring(6, 8);
// //     return "$day-$month-$year";
// //   }
// //
// //   Widget buildStatusDots(String status) {
// //     final count =
// //         status.toUpperCase().split('').where((c) => c == 'X').length;
// //
// //     return Row(
// //       children: [
// //         buildDot(count >= 1),
// //         const SizedBox(width: 6),
// //         buildDot(count >= 2),
// //       ],
// //     );
// //   }
// //
// //   Widget buildDot(bool active) {
// //     return Container(
// //       width: 14,
// //       height: 14,
// //       decoration: BoxDecoration(
// //         color: active ? Colors.blue : Colors.white,
// //         shape: BoxShape.circle,
// //         border: Border.all(color: Colors.grey.shade400),
// //       ),
// //     );
// //   }
// // }
// import 'package:flutter/material.dart';
// import 'package:purchase_order_app/services/dashboard_page.dart';
// import 'package:purchase_order_app/services/po_pdf_screen.dart';
// import '../controllers/po_controller.dart';
// import '../models/po_model.dart';
// import '../screens/analytics_screen.dart';
// import '../screens/po_chat_screen.dart';
// import '../screens/po_delay_screen.dart';
// import '../screens/rejection_screen.dart';
// import '../services/po_api_service.dart';
// import '../widgets/top_header.dart';
// import 'auth_service.dart';
// import 'express_po_service.dart';
// import 'package:google_fonts/google_fonts.dart';
// import '../screens/login_page.dart';
//
// class POListPage extends StatefulWidget {
//   const POListPage({super.key});
//
//   @override
//   State<POListPage> createState() => _POListPageState();
// }
//
// class _POListPageState extends State<POListPage> {
//   TextEditingController searchController = TextEditingController();
//   String searchQuery = "";
//   final PoController controller = PoController();
//
//   PoModel? selectedPO;
//   List<dynamic> poList = [];
//   bool loading = true;
//   int currentIndex = -1;
//   bool isListening = false;
//   List expressPOs = [];
//   bool isSpeaking = false;
//
//   void loadExpressPOs() async {
//     expressPOs = await ExpressPoService().getExpressPOs();
//     setState(() {});
//   }
//
//   void filterPoLessThan(int amount) {
//     setState(() {
//       poList = poList.where((po) {
//         final value = double.tryParse(po['Total_amount'].toString()) ?? 0;
//         return value < amount;
//       }).toList();
//     });
//   }
//
//   void filterPoGreaterThan(int amount) {
//     setState(() {
//       poList = poList.where((po) {
//         final value = double.tryParse(po['Total_amount'].toString()) ?? 0;
//         return value > amount;
//       }).toList();
//     });
//   }
//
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
//     if (days < 3) return Colors.green;
//     if (days <= 5) return Colors.orange;
//     return Colors.red;
//   }
//
//   @override
//   void initState() {
//     super.initState();
//     fetchPOs();
//
//     controller.init();
//     controller.onSttStatus = (status) {
//       if (!mounted) return;
//       setState(() {
//         isListening = status == "listening";
//       });
//     };
//   }
//
//   Future<void> openPoByIndex(int index) async {
//     if (index < 0 || index >= poList.length) return;
//
//     currentIndex = index;
//     final po = poList[index];
//
//     final file = await PoApiService().downloadPoPdf(po['Purchase_Order']);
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
//   }
//
//   void logout() {
//     AuthService.logout();
//
//     Navigator.pushAndRemoveUntil(
//       context,
//       MaterialPageRoute(builder: (_) => const LoginPage()),
//           (route) => false,
//     );
//   }
//
//   int selectedTab = 0;
//   List<dynamic> clarificationList = [];
//
//   void fetchPOs() async {
//     setState(() => loading = true);
//
//     final results = await Future.wait([
//       PoApiService().getAllPOs(),
//       ExpressPoService().getExpressPOs(),
//       PoApiService().getClarificationPOs(),
//     ]);
//
//     final poData = results[0];
//     expressPOs = results[1];
//     clarificationList = results[2];
//
//     if (AuthService.isLevel1()) {
//       poList = poData.where((po) => po['Rel_status'] == "").toList();
//     } else if (AuthService.isLevel2()) {
//       poList = poData.where((po) => po['Rel_status'] == "X").toList();
//     } else {
//       poList = poData;
//     }
//
//     setState(() {
//       loading = false;
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//
//     final baseList = (selectedTab == 0) ? poList : clarificationList;
//
//     final displayList = baseList.where((po) {
//       final poNumber = (po['Purchase_Order'] ?? "").toString().toLowerCase();
//       final vendor = (po['Name1'] ?? "").toString().toLowerCase();
//
//       return poNumber.contains(searchQuery.toLowerCase()) ||
//           vendor.contains(searchQuery.toLowerCase());
//     }).toList();
//
//     return Scaffold(
//       backgroundColor: Theme.of(context).scaffoldBackgroundColor,
//
//       body: SafeArea(
//         child: Column(
//           children: [
//
//             buildTopHeader(
//               context,
//               onMicPressed: controller.startMic,
//               clarificationCount: clarificationList.length,
//               isListening: isListening,
//               selectedTab: selectedTab,
//               onTabChanged: (index) {
//                 setState(() => selectedTab = index);
//               },
//               onHomePressed: () {
//                 Navigator.pushAndRemoveUntil(
//                   context,
//                   MaterialPageRoute(builder: (_) => const DashboardPage()),
//                       (route) => false,
//                 );
//               },
//               onLogout: logout,
//               searchController: searchController,
//               onSearchChanged: (value) {
//                 setState(() {
//                   searchQuery = value;
//                 });
//               },
//             ),
//
//             Expanded(
//               child: loading
//                   ? const Center(child: CircularProgressIndicator())
//                   : ListView.builder(
//                 itemCount: displayList.length,
//                 itemBuilder: (context, index) {
//                   final po = displayList[index];
//                   return poCard(po, index);
//                 },
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget poCard(dynamic po, int index) {
//
//     final ageDays = calculateAgeDays(po['Date'] ?? "");
//
//     final isExpress = expressPOs.any(
//             (e) => e["Ebeln"].toString() ==
//             po['Purchase_Order'].toString());
//
//     return GestureDetector(
//
//       onTap: () async {
//
//         currentIndex = index;
//
//         final file =
//         await PoApiService().downloadPoPdf(po['Purchase_Order']);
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
//       },
//
//       child: Stack(
//
//         children: [
//
//           Container(
//             margin: const EdgeInsets.all(10),
//             padding: const EdgeInsets.all(12),
//
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(16),
//
//               color: Theme.of(context).cardColor,
//
//               border: Border.all(
//                 color: const Color(0xFF7CC6FF),
//                 width: 1.5,
//               ),
//
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.black.withOpacity(0.08),
//                   blurRadius: 8,
//                   offset: const Offset(0, 4),
//                 ),
//               ],
//             ),
//
//             child: Row(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//
//                 Container(
//                   width: 28,
//                   height: 28,
//                   alignment: Alignment.center,
//                   decoration: BoxDecoration(
//                     color: Colors.blue.shade400,
//                     shape: BoxShape.circle,
//                   ),
//                   child: Text(
//                     '${index + 1}',
//                     style: const TextStyle(
//                         color: Colors.white,
//                         fontWeight: FontWeight.bold),
//                   ),
//                 ),
//
//                 const SizedBox(width: 12),
//
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//
//                       Row(
//                         children: [
//                           Expanded(
//                             child: Text(
//                               "PO NO: ${po['Purchase_Order']}",
//                               style: GoogleFonts.inter(
//                                 fontWeight: FontWeight.bold,
//                                 fontSize: 15,
//                                 color: Theme.of(context)
//                                     .textTheme
//                                     .bodyLarge
//                                     ?.color,
//                               ),
//                             ),
//                           ),
//
//                           Text(
//                             formatDate(po['Date'] ?? ""),
//                             style: GoogleFonts.inter(
//                               fontSize: 12,
//                               fontWeight: FontWeight.bold,
//                               color: Theme.of(context)
//                                   .textTheme
//                                   .bodyMedium
//                                   ?.color,
//                             ),
//                           ),
//                         ],
//                       ),
//
//                       Text(
//                         "VENDOR: ${po['Name1']}",
//                         style: GoogleFonts.inter(
//                           fontSize: 12,
//                           fontWeight: FontWeight.bold,
//                           color:
//                           Theme.of(context).textTheme.bodyMedium?.color,
//                         ),
//                       ),
//
//                       Text(
//                         "AMOUNT: ${po['Total_amount']}  ${po['Currency_Key']}",
//                         style: GoogleFonts.inter(
//                           fontSize: 12,
//                           fontWeight: FontWeight.bold,
//                           color:
//                           Theme.of(context).textTheme.bodyMedium?.color,
//                         ),
//                       ),
//
//                       Text(
//                         "Type: ${po['Purchasing_Doc_Type']}",
//                         style: GoogleFonts.inter(
//                           fontSize: 12,
//                           color:
//                           Theme.of(context).textTheme.bodyMedium?.color,
//                         ),
//                       ),
//
//                       Text(
//                         "Purchase Grp: ${po['Purch_doc_desc']}",
//                         style: GoogleFonts.inter(
//                           fontSize: 12,
//                           color:
//                           Theme.of(context).textTheme.bodyMedium?.color,
//                         ),
//                       ),
//
//                       Text(
//                         "PO Created By: ${po['POCreatedBy']}",
//                         style: GoogleFonts.inter(
//                           fontSize: 12,
//                           color:
//                           Theme.of(context).textTheme.bodyMedium?.color,
//                         ),
//                       ),
//
//                       Text(
//                         "PR Created By: ${po['PRCreatedBy']}",
//                         style: GoogleFonts.inter(
//                           fontSize: 12,
//                           color:
//                           Theme.of(context).textTheme.bodyMedium?.color,
//                         ),
//                       ),
//
//                       Row(
//                         children: [
//
//                           buildStatusDots(po['Rel_status'] ?? ""),
//
//                           const SizedBox(width: 14),
//
//                           Icon(Icons.volume_up, size: 18, color: Colors.green),
//                           const SizedBox(width: 10),
//
//                           Icon(Icons.chat_bubble_outline,
//                               size: 18, color: Colors.blue),
//                           const SizedBox(width: 10),
//
//                           Icon(Icons.pending_actions,
//                               size: 18, color: Colors.red),
//                           const SizedBox(width: 10),
//
//                           Icon(Icons.analytics,
//                               size: 18, color: Colors.purple),
//                         ],
//                       )
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//
//           if (isExpress)
//             Positioned(
//               top: 4,
//               right: 14,
//               child: Container(
//                 padding:
//                 const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
//                 decoration: BoxDecoration(
//                   color: Colors.orange,
//                   borderRadius: BorderRadius.circular(6),
//                 ),
//                 child: const Text(
//                   "⚡ EXPRESS",
//                   style: TextStyle(
//                     color: Colors.white,
//                     fontSize: 12,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//               ),
//             ),
//
//           Positioned(
//             bottom: 5,
//             right: 10,
//             child: Chip(
//               label: Text(
//                 "$ageDays D",
//                 style: GoogleFonts.inter(
//                   color: Colors.white,
//                   fontWeight: FontWeight.bold,
//                   fontSize: 12,
//                 ),
//               ),
//               backgroundColor: getAgeColor(ageDays),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   String formatDate(String rawDate) {
//     if (rawDate.length != 8) return rawDate;
//     final year = rawDate.substring(0, 4);
//     final month = rawDate.substring(4, 6);
//     final day = rawDate.substring(6, 8);
//     return "$day-$month-$year";
//   }
//
//   Widget buildStatusDots(String status) {
//     final count =
//         status.toUpperCase().split('').where((c) => c == 'X').length;
//
//     return Row(
//       children: [
//         buildDot(count >= 1),
//         const SizedBox(width: 6),
//         buildDot(count >= 2),
//       ],
//     );
//   }
//
//   Widget buildDot(bool active) {
//     return Container(
//       width: 14,
//       height: 14,
//       decoration: BoxDecoration(
//         color: active
//             ? Theme.of(context).colorScheme.primary
//             : Theme.of(context).cardColor,
//         shape: BoxShape.circle,
//         border: Border.all(color: Colors.grey.shade400),
//       ),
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
import '../screens/rejection_screen.dart';
import '../services/po_api_service.dart';
import '../widgets/top_header.dart';
import 'auth_service.dart';
import 'express_po_service.dart';
import 'package:google_fonts/google_fonts.dart';
import '../screens/login_page.dart';

class POListPage extends StatefulWidget {
  const POListPage({super.key});

  @override
  State<POListPage> createState() => _POListPageState();
}

class _POListPageState extends State<POListPage> {

  TextEditingController searchController = TextEditingController();
  String searchQuery = "";

  final PoController controller = PoController();

  List<dynamic> poList = [];
  List expressPOs = [];
  List<dynamic> clarificationList = [];

  bool loading = true;
  bool isListening = false;

  int selectedTab = 0;
  int currentIndex = -1;

  void loadExpressPOs() async {
    expressPOs = await ExpressPoService().getExpressPOs();
    setState(() {});
  }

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
    if (days < 3) return Colors.green;
    if (days <= 5) return Colors.orange;
    return Colors.red;
  }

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
  }

  void fetchPOs() async {

    setState(() => loading = true);

    final results = await Future.wait([
      PoApiService().getAllPOs(),
      ExpressPoService().getExpressPOs(),
      PoApiService().getClarificationPOs(),
    ]);

    final poData = results[0];
    expressPOs = results[1];
    clarificationList = results[2];

    if (AuthService.isLevel1()) {
      poList = poData.where((po) => po['Rel_status'] == "").toList();
    }
    else if (AuthService.isLevel2()) {
      poList = poData.where((po) => po['Rel_status'] == "X").toList();
    }
    else {
      poList = poData;
    }

    setState(() {
      loading = false;
    });
  }

  void logout() {

    AuthService.logout();

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginPage()),
          (route) => false,
    );
  }
  @override
  Widget build(BuildContext context) {

    final baseList = (selectedTab == 0) ? poList : clarificationList;

    final displayList = baseList.where((po) {

      final poNumber = (po['Purchase_Order'] ?? "").toString().toLowerCase();
      final vendor = (po['Name1'] ?? "").toString().toLowerCase();

      return poNumber.contains(searchQuery.toLowerCase()) ||
          vendor.contains(searchQuery.toLowerCase());

    }).toList();

    return Scaffold(
      backgroundColor: Colors.transparent,

      body: Stack(
        children: [

          /// BACKGROUND IMAGE
          Positioned.fill(
            child: Image.asset(
              "assets/images/background.png",
              fit: BoxFit.cover,
            ),
          ),

          /// LIGHT OVERLAY
          Positioned.fill(
            child: Container(
              color: Colors.white.withOpacity(0.65),
            ),
          ),

          /// MAIN CONTENT
          SafeArea(
            child: Column(
              children: [

                buildTopHeader(
                  context,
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
                      MaterialPageRoute(
                          builder: (_) => const DashboardPage()),
                          (route) => false,
                    );
                  },

                  onLogout: logout,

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

                      return poCard(po, index);
                    },
                  ),
                ),

              ],
            ),
          ),
        ],
      ),
    );
  }
  // @override
  // Widget build(BuildContext context) {
  //
  //   final baseList = (selectedTab == 0) ? poList : clarificationList;
  //
  //   final displayList = baseList.where((po) {
  //
  //     final poNumber = (po['Purchase_Order'] ?? "").toString().toLowerCase();
  //     final vendor = (po['Name1'] ?? "").toString().toLowerCase();
  //
  //     return poNumber.contains(searchQuery.toLowerCase()) ||
  //         vendor.contains(searchQuery.toLowerCase());
  //
  //   }).toList();
  //
  //   return Scaffold(
  //
  //    backgroundColor: Colors.transparent,
  //     // backgroundColor: Theme.of(context).scaffoldBackgroundColor,
  //
  //     body: SafeArea(
  //       child: Column(
  //         children: [
  //
  //           buildTopHeader(
  //             context,
  //             onMicPressed: controller.startMic,
  //             clarificationCount: clarificationList.length,
  //             isListening: isListening,
  //             selectedTab: selectedTab,
  //
  //             onTabChanged: (index) {
  //               setState(() => selectedTab = index);
  //             },
  //
  //             onHomePressed: () {
  //               Navigator.pushAndRemoveUntil(
  //                 context,
  //                 MaterialPageRoute(builder: (_) => const DashboardPage()),
  //                     (route) => false,
  //               );
  //             },
  //
  //             onLogout: logout,
  //
  //             searchController: searchController,
  //
  //             onSearchChanged: (value) {
  //               setState(() {
  //                 searchQuery = value;
  //               });
  //             },
  //           ),
  //
  //           Expanded(
  //
  //             child: loading
  //                 ? const Center(child: CircularProgressIndicator())
  //                 : ListView.builder(
  //
  //               itemCount: displayList.length,
  //
  //               itemBuilder: (context, index) {
  //
  //                 final po = displayList[index];
  //
  //                 return poCard(po, index);
  //               },
  //             ),
  //           ),
  //         ],
  //       ),
  //     ),
  //   );
  // }

  Widget poCard(dynamic po, int index) {

    final ageDays = calculateAgeDays(po['Date'] ?? "");

    final isExpress = expressPOs.any(
            (e) => e["Ebeln"].toString() ==
            po['Purchase_Order'].toString());

    return GestureDetector(

      onTap: () async {

        currentIndex = index;

        final file =
        await PoApiService().downloadPoPdf(po['Purchase_Order']);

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
      },

      child: Stack(
        children: [

          Container(

            margin: const EdgeInsets.all(10),
            padding: const EdgeInsets.all(12),

            decoration: BoxDecoration(

              borderRadius: BorderRadius.circular(16),

              color: Theme.of(context).cardColor,

              border: Border.all(
                color: const Color(0xFF7CC6FF),
                width: 1.5,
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
                        color: Colors.white,
                        fontWeight: FontWeight.bold),
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      Row(
                        children: [

                          Expanded(
                            child: Text(
                              "PO NO: ${po['Purchase_Order']}",
                              style: GoogleFonts.inter(
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                                color: Theme.of(context)
                                    .textTheme
                                    .bodyLarge
                                    ?.color,
                              ),
                            ),
                          ),

                          Text(
                            formatDate(po['Date'] ?? ""),
                            style: GoogleFonts.inter(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.color,
                            ),
                          ),
                        ],
                      ),

                      Text(
                        "VENDOR: ${po['Name1']}",
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context)
                              .textTheme
                              .bodyMedium
                              ?.color,
                        ),
                      ),

                      Text(
                        "AMOUNT: ${po['Total_amount']} ${po['Currency_Key']}",
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context)
                              .textTheme
                              .bodyMedium
                              ?.color,
                        ),
                      ),

                      Text(
                        "Type: ${po['Purchasing_Doc_Type']}",
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          color: Theme.of(context)
                              .textTheme
                              .bodyMedium
                              ?.color,
                        ),
                      ),

                      Text(
                        "Purchase Grp: ${po['Purch_doc_desc']}",
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          color: Theme.of(context)
                              .textTheme
                              .bodyMedium
                              ?.color,
                        ),
                      ),

                      Text(
                        "PO Created By: ${po['POCreatedBy']}",
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          color: Theme.of(context)
                              .textTheme
                              .bodyMedium
                              ?.color,
                        ),
                      ),

                      Text(
                        "PR Created By: ${po['PRCreatedBy']}",
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          color: Theme.of(context)
                              .textTheme
                              .bodyMedium
                              ?.color,
                        ),
                      ),

                      const SizedBox(height: 6),

                      Row(
                        children: [

                          buildStatusDots(po['Rel_status'] ?? ""),

                          const SizedBox(width: 12),

                          iconCircle(Icons.volume_up, Colors.green),
                          iconCircle(Icons.chat_bubble_outline, Colors.blue),
                          iconCircle(Icons.pending_actions, Colors.red),
                          iconCircle(Icons.analytics, Colors.purple),
                        ],
                      )
                    ],
                  ),
                ),
              ],
            ),
          ),

          if (isExpress)
            Positioned(
              top: 4,
              right: 14,
              child: Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.orange,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: const Text(
                  "⚡ EXPRESS",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

          Positioned(
            bottom: 5,
            right: 10,
            child: Chip(
              label: Text(
                "$ageDays D",
                style: GoogleFonts.inter(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
              backgroundColor: getAgeColor(ageDays),
            ),
          ),
        ],
      ),
    );
  }

  Widget iconCircle(IconData icon, Color color) {

    return Container(
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.all(6),

      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        shape: BoxShape.circle,
      ),

      child: Icon(
        icon,
        size: 18,
        color: color,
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
        color: active
            ? Theme.of(context).colorScheme.primary
            : Theme.of(context).cardColor,

        shape: BoxShape.circle,

        border: Border.all(color: Colors.grey.shade400),
      ),
    );
  }
}
