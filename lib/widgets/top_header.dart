// // // // // import 'package:flutter/material.dart';
// // // // //
// // // // // Widget buildTopHeader({
// // // // //   required VoidCallback onMicPressed,
// // // // //   required VoidCallback onHomePressed,
// // // // //   required bool isListening,
// // // // //   required int selectedTab, // 0 for PO List, 1 for Clarifications
// // // // //   required Function(int) onTabChanged,
// // // // //   required Function(String) onSearchChanged,
// // // // //   required TextEditingController searchController,
// // // // //   required int clarificationCount,
// // // // // }) {
// // // // //   return Container(
// // // // //     padding: const EdgeInsets.all(14),
// // // // //     decoration: BoxDecoration(
// // // // //       color: const Color(0xFFFFF6FF),
// // // // //       borderRadius: BorderRadius.circular(22),
// // // // //     ),
// // // // //     child: Column(
// // // // //       crossAxisAlignment: CrossAxisAlignment.start,
// // // // //       children: [
// // // // //
// // // // //         // 🔹 Top Row (Logo + Icons)
// // // // //         Row(
// // // // //           children: [
// // // // //             Image.asset(
// // // // //               "lib/models/vosk/logo.jpeg",
// // // // //               height: 36,
// // // // //             ),
// // // // //             const Spacer(),
// // // // //
// // // // //             // 🏠 HOME BUTTON (NOW WORKING)
// // // // //             GestureDetector(
// // // // //               onTap: onHomePressed,
// // // // //               child: buildCircleIcon(Icons.home),
// // // // //             ),
// // // // //
// // // // //             const SizedBox(width: 8),
// // // // //             buildCircleIcon(Icons.notifications),
// // // // //             const SizedBox(width: 8),
// // // // //             buildCircleIcon(Icons.person),
// // // // //           ],
// // // // //         ),
// // // // //
// // // // //         const SizedBox(height: 14),
// // // // //
// // // // //         // 🔍 Search + 🎤 Speak
// // // // //         Row(
// // // // //           children: [
// // // // //             Expanded(
// // // // //               child: Container(
// // // // //                 height: 45,
// // // // //                 padding: const EdgeInsets.symmetric(horizontal: 16),
// // // // //                 decoration: BoxDecoration(
// // // // //                   color: const Color(0xFFFFE6C8),
// // // // //                   borderRadius: BorderRadius.circular(30),
// // // // //                 ),
// // // // //                 // child: const Row(
// // // // //                 //   children: [
// // // // //                 //     Icon(Icons.search, color: Colors.grey),
// // // // //                 //     SizedBox(width: 8),
// // // // //                 //     Text("Search...", style: TextStyle(color: Colors.grey)),
// // // // //                 //   ],
// // // // //                 // ),
// // // // //                 child: Row(
// // // // //                   children: [
// // // // //                     const Icon(Icons.search, color: Colors.grey),
// // // // //                     const SizedBox(width: 8),
// // // // //                     Expanded(
// // // // //                       child: TextField(
// // // // //                         controller: searchController,
// // // // //                         onChanged: onSearchChanged,
// // // // //                         decoration: const InputDecoration(
// // // // //                           hintText: "Search PO or Vendor...",
// // // // //                           border: InputBorder.none,
// // // // //                         ),
// // // // //                       ),
// // // // //                     ),
// // // // //                   ],
// // // // //                 ),
// // // // //               ),
// // // // //             ),
// // // // //             const SizedBox(width: 10),
// // // // //
// // // // //             GestureDetector(
// // // // //               onTap: onMicPressed,
// // // // //               child: Container(
// // // // //                 height: 45,
// // // // //                 padding: const EdgeInsets.symmetric(horizontal: 18),
// // // // //                 decoration: BoxDecoration(
// // // // //                   color: Colors.orange,
// // // // //                   borderRadius: BorderRadius.circular(30),
// // // // //                 ),
// // // // //                 child: const Row(
// // // // //                   children: [
// // // // //                     Icon(Icons.mic, color: Colors.black),
// // // // //                     SizedBox(width: 6),
// // // // //                     Text("Speak", style: TextStyle(fontWeight: FontWeight.bold)),
// // // // //                   ],
// // // // //                 ),
// // // // //               ),
// // // // //             ),
// // // // //           ],
// // // // //         ),
// // // // //
// // // // //         const SizedBox(height: 16),
// // // // //
// // // // //         const Text(
// // // // //           "Purchase Orders",
// // // // //           style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
// // // // //         ),
// // // // //
// // // // //         const SizedBox(height: 10),
// // // // //
// // // // //       //   new
// // // // //         Row(
// // // // //           children: [
// // // // //             // PO List Tab
// // // // //             GestureDetector(
// // // // //               onTap: () => onTabChanged(0),
// // // // //               child: Column(
// // // // //                 children: [
// // // // //                   Text("≡  PO List",
// // // // //                       style: TextStyle(color: selectedTab == 0 ? Colors.black : Colors.grey, fontWeight: selectedTab == 0 ? FontWeight.bold : FontWeight.normal)),
// // // // //                   const SizedBox(height: 4),
// // // // //                   if (selectedTab == 0) Container(width: 60, height: 2, color: Colors.blue),
// // // // //                 ],
// // // // //               ),
// // // // //             ),
// // // // //             const SizedBox(width: 20),
// // // // //
// // // // //             // Clarifications Tab
// // // // //             GestureDetector(
// // // // //               onTap: () => onTabChanged(1),
// // // // //               child: Column(
// // // // //                 children: [
// // // // //                   Row(
// // // // //                     children: [
// // // // //                       Text("💬 Clarifications",
// // // // //                           style: TextStyle(color: selectedTab == 1 ? Colors.black : Colors.grey, fontWeight: selectedTab == 1 ? FontWeight.bold : FontWeight.normal)),
// // // // //                       const SizedBox(width: 6),
// // // // //                       Container(
// // // // //                         padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
// // // // //                         decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(12)),
// // // // //                         child: Text(
// // // // //                             clarificationCount.toString(),
// // // // //                             style: const TextStyle(color: Colors.white, fontSize: 12)),
// // // // //                       )
// // // // //                     ],
// // // // //                   ),
// // // // //                   const SizedBox(height: 4),
// // // // //                   if (selectedTab == 1) Container(width: 100, height: 2, color: Colors.blue),
// // // // //                 ],
// // // // //               ),
// // // // //             )
// // // // //           ],
// // // // //         )
// // // // //       ],
// // // // //     ),
// // // // //   );
// // // // // }
// // // // //
// // // // // Widget buildCircleIcon(IconData icon) {
// // // // //   return CircleAvatar(
// // // // //     backgroundColor: Colors.pink.shade50,
// // // // //     child: Icon(icon, color: Colors.black),
// // // // //   );
// // // // // }
// // // //
// // // //
// // // // import 'package:flutter/material.dart';
// // // //
// // // // Widget buildTopHeader({
// // // //   required VoidCallback onMicPressed,
// // // //   required VoidCallback onHomePressed,
// // // //   required VoidCallback onLogout, // ⭐ added logout
// // // //   required bool isListening,
// // // //   required int selectedTab,
// // // //   required Function(int) onTabChanged,
// // // //   required Function(String) onSearchChanged,
// // // //   required TextEditingController searchController,
// // // //   required int clarificationCount,
// // // // }) {
// // // //   return Container(
// // // //     padding: const EdgeInsets.all(14),
// // // //     decoration: BoxDecoration(
// // // //       color: const Color(0xFFFFF6FF),
// // // //       borderRadius: BorderRadius.circular(22),
// // // //     ),
// // // //     child: Column(
// // // //       crossAxisAlignment: CrossAxisAlignment.start,
// // // //       children: [
// // // //
// // // //         /// 🔹 Top Row (Logo + Icons)
// // // //         Row(
// // // //           children: [
// // // //             Image.asset(
// // // //               "lib/models/vosk/logo.jpeg",
// // // //               height: 36,
// // // //             ),
// // // //
// // // //             const Spacer(),
// // // //
// // // //             /// 🏠 HOME BUTTON
// // // //             GestureDetector(
// // // //               onTap: onHomePressed,
// // // //               child: buildCircleIcon(Icons.home),
// // // //             ),
// // // //
// // // //             const SizedBox(width: 8),
// // // //
// // // //             /// 🔔 Notification Icon
// // // //             buildCircleIcon(Icons.notifications),
// // // //
// // // //             const SizedBox(width: 8),
// // // //
// // // //             /// 👤 Profile Dropdown
// // // //             PopupMenuButton<String>(
// // // //               icon: CircleAvatar(
// // // //                 backgroundColor: Colors.white,
// // // //                 child: const Icon(Icons.person, color: Colors.black),
// // // //               ),
// // // //               shape: RoundedRectangleBorder(
// // // //                 borderRadius: BorderRadius.circular(12),
// // // //               ),
// // // //               onSelected: (value) {
// // // //                 if (value == "logout") {
// // // //                   onLogout();
// // // //                 }
// // // //               },
// // // //               itemBuilder: (context) => [
// // // //                 const PopupMenuItem(
// // // //                   value: "profile",
// // // //                   child: Row(
// // // //                     children: [
// // // //                       Icon(Icons.person),
// // // //                       SizedBox(width: 10),
// // // //                       Text("Profile"),
// // // //                     ],
// // // //                   ),
// // // //                 ),
// // // //                 const PopupMenuItem(
// // // //                   value: "logout",
// // // //                   child: Row(
// // // //                     children: [
// // // //                       Icon(Icons.logout, color: Colors.red),
// // // //                       SizedBox(width: 10),
// // // //                       Text("Logout"),
// // // //                     ],
// // // //                   ),
// // // //                 ),
// // // //               ],
// // // //             ),
// // // //           ],
// // // //         ),
// // // //
// // // //         const SizedBox(height: 14),
// // // //
// // // //         /// 🔍 Search + 🎤 Speak
// // // //         Row(
// // // //           children: [
// // // //             Expanded(
// // // //               child: Container(
// // // //                 height: 45,
// // // //                 padding: const EdgeInsets.symmetric(horizontal: 16),
// // // //                 decoration: BoxDecoration(
// // // //                   color: const Color(0xFFFFE6C8),
// // // //                   borderRadius: BorderRadius.circular(30),
// // // //                 ),
// // // //                 child: Row(
// // // //                   children: [
// // // //                     const Icon(Icons.search, color: Colors.grey),
// // // //                     const SizedBox(width: 8),
// // // //                     Expanded(
// // // //                       child: TextField(
// // // //                         controller: searchController,
// // // //                         onChanged: onSearchChanged,
// // // //                         decoration: const InputDecoration(
// // // //                           hintText: "Search PO or Vendor...",
// // // //                           border: InputBorder.none,
// // // //                         ),
// // // //                       ),
// // // //                     ),
// // // //                   ],
// // // //                 ),
// // // //               ),
// // // //             ),
// // // //
// // // //             const SizedBox(width: 10),
// // // //
// // // //             /// 🎤 Voice Button
// // // //             GestureDetector(
// // // //               onTap: onMicPressed,
// // // //               child: Container(
// // // //                 height: 45,
// // // //                 padding: const EdgeInsets.symmetric(horizontal: 18),
// // // //                 decoration: BoxDecoration(
// // // //                   color: Colors.orange,
// // // //                   borderRadius: BorderRadius.circular(30),
// // // //                 ),
// // // //                 child: const Row(
// // // //                   children: [
// // // //                     Icon(Icons.mic, color: Colors.black),
// // // //                     SizedBox(width: 6),
// // // //
// // // //                   ],
// // // //                 ),
// // // //               ),
// // // //             ),
// // // //           ],
// // // //         ),
// // // //
// // // //         const SizedBox(height: 16),
// // // //
// // // //         /// Title
// // // //         const Text(
// // // //           "Purchase Orders",
// // // //           style: TextStyle(
// // // //             fontSize: 20,
// // // //             fontWeight: FontWeight.bold,
// // // //           ),
// // // //         ),
// // // //
// // // //         const SizedBox(height: 10),
// // // //
// // // //         /// Tabs (PO List / Clarifications)
// // // //         Row(
// // // //           children: [
// // // //
// // // //             /// PO List Tab
// // // //             GestureDetector(
// // // //               onTap: () => onTabChanged(0),
// // // //               child: Column(
// // // //                 children: [
// // // //                   Text(
// // // //                     "≡  PO List",
// // // //                     style: TextStyle(
// // // //                       color: selectedTab == 0
// // // //                           ? Colors.black
// // // //                           : Colors.grey,
// // // //                       fontWeight: selectedTab == 0
// // // //                           ? FontWeight.bold
// // // //                           : FontWeight.normal,
// // // //                     ),
// // // //                   ),
// // // //                   const SizedBox(height: 4),
// // // //                   if (selectedTab == 0)
// // // //                     Container(
// // // //                       width: 60,
// // // //                       height: 2,
// // // //                       color: Colors.blue,
// // // //                     ),
// // // //                 ],
// // // //               ),
// // // //             ),
// // // //
// // // //             const SizedBox(width: 20),
// // // //
// // // //             /// Clarifications Tab
// // // //             GestureDetector(
// // // //               onTap: () => onTabChanged(1),
// // // //               child: Column(
// // // //                 children: [
// // // //                   Row(
// // // //                     children: [
// // // //                       Text(
// // // //                         "💬 Clarifications",
// // // //                         style: TextStyle(
// // // //                           color: selectedTab == 1
// // // //                               ? Colors.black
// // // //                               : Colors.grey,
// // // //                           fontWeight: selectedTab == 1
// // // //                               ? FontWeight.bold
// // // //                               : FontWeight.normal,
// // // //                         ),
// // // //                       ),
// // // //
// // // //                       const SizedBox(width: 6),
// // // //
// // // //                       /// 🔴 Clarification Count
// // // //                       Container(
// // // //                         padding: const EdgeInsets.symmetric(
// // // //                           horizontal: 6,
// // // //                           vertical: 2,
// // // //                         ),
// // // //                         decoration: BoxDecoration(
// // // //                           color: Colors.red,
// // // //                           borderRadius: BorderRadius.circular(12),
// // // //                         ),
// // // //                         child: Text(
// // // //                           clarificationCount.toString(),
// // // //                           style: const TextStyle(
// // // //                             color: Colors.white,
// // // //                             fontSize: 12,
// // // //                           ),
// // // //                         ),
// // // //                       ),
// // // //                     ],
// // // //                   ),
// // // //
// // // //                   const SizedBox(height: 4),
// // // //
// // // //                   if (selectedTab == 1)
// // // //                     Container(
// // // //                       width: 100,
// // // //                       height: 2,
// // // //                       color: Colors.blue,
// // // //                     ),
// // // //                 ],
// // // //               ),
// // // //             ),
// // // //           ],
// // // //         ),
// // // //       ],
// // // //     ),
// // // //   );
// // // // }
// // // //
// // // // /// 🔹 Circle Icon Widget
// // // // Widget buildCircleIcon(IconData icon) {
// // // //   return CircleAvatar(
// // // //     backgroundColor: Colors.white,
// // // //     child: Icon(icon, color: Colors.black),
// // // //   );
// // // // }
// // // import 'package:flutter/material.dart';
// // // import 'theme_controller.dart';
// // //
// // // Widget buildTopHeader({
// // //   required VoidCallback onMicPressed,
// // //   required VoidCallback onHomePressed,
// // //   required VoidCallback onLogout,
// // //   required bool isListening,
// // //   required int selectedTab,
// // //   required Function(int) onTabChanged,
// // //   required Function(String) onSearchChanged,
// // //   required TextEditingController searchController,
// // //   required int clarificationCount,
// // // }) {
// // //   return Container(
// // //     padding: const EdgeInsets.all(14),
// // //     decoration: BoxDecoration(
// // //       color: const Color(0xFFE3F2FD), // ✅ Light Sky Blue Background
// // //       borderRadius: BorderRadius.circular(22),
// // //     ),
// // //     child: Column(
// // //       crossAxisAlignment: CrossAxisAlignment.start,
// // //       children: [
// // //
// // //         /// 🔹 Top Row (Logo + Icons)
// // //         Row(
// // //           children: [
// // //             Image.asset(
// // //               "lib/models/vosk/logo.jpeg",
// // //               height: 36,
// // //             ),
// // //
// // //             const Spacer(),
// // //
// // //             /// 🏠 HOME BUTTON
// // //             GestureDetector(
// // //               onTap: onHomePressed,
// // //               child: buildCircleIcon(Icons.home),
// // //             ),
// // //
// // //             const SizedBox(width: 8),
// // //
// // //             /// 🔔 Notification
// // //             buildCircleIcon(Icons.notifications),
// // //
// // //             const SizedBox(width: 8),
// // //
// // //             /// 👤 Profile Dropdown
// // //             PopupMenuButton<String>(
// // //               icon: CircleAvatar(
// // //                 backgroundColor: Colors.white,
// // //                 child: const Icon(Icons.person, color: Colors.black),
// // //               ),
// // //               shape: RoundedRectangleBorder(
// // //                 borderRadius: BorderRadius.circular(12),
// // //               ),
// // //               onSelected: (value) {
// // //                 if (value == "logout") {
// // //                   onLogout();
// // //                 }
// // //
// // //                 if (value == "theme") {
// // //                   showThemeDialog(context);
// // //                 }
// // //               },
// // //
// // //               itemBuilder: (context) => [
// // //                 const PopupMenuItem(
// // //                   value: "profile",
// // //                   child: Row(
// // //                     children: [
// // //                       Icon(Icons.person),
// // //                       SizedBox(width: 10),
// // //                       Text("Profile"),
// // //                     ],
// // //                   ),
// // //                 ),
// // //                 const PopupMenuItem(
// // //                   value: "theme",
// // //                   child: Row(
// // //                     children: [
// // //                       Icon(Icons.palette, color: Colors.black),
// // //                       SizedBox(width: 10),
// // //                       Text("Theme"),
// // //                     ],
// // //                   ),
// // //                 ),
// // //                 const PopupMenuItem(
// // //                   value: "logout",
// // //                   child: Row(
// // //                     children: [
// // //                       Icon(Icons.logout, color: Colors.black),
// // //                       SizedBox(width: 10),
// // //                       Text("Logout"),
// // //                     ],
// // //                   ),
// // //                 ),
// // //               ],
// // //             ),
// // //           ],
// // //         ),
// // //
// // //
// // //
// // //         const SizedBox(height: 16),
// // //
// // //         /// 🔍 Google Style Search Bar with Mic
// // //         Container(
// // //           height: 48,
// // //           padding: const EdgeInsets.symmetric(horizontal: 16),
// // //           decoration: BoxDecoration(
// // //             color: Colors.white, // ✅ White Search Bar
// // //             borderRadius: BorderRadius.circular(30),
// // //             boxShadow: [
// // //               BoxShadow(
// // //                 color: Colors.black12,
// // //
// // //                 blurRadius: 4,
// // //                 offset: Offset(0, 2),
// // //               )
// // //             ],
// // //           ),
// // //           child: Row(
// // //             children: [
// // //               const Icon(Icons.search, color: Colors.grey),
// // //
// // //               const SizedBox(width: 8),
// // //
// // //               Expanded(
// // //                 child: TextField(
// // //                   controller: searchController,
// // //                   onChanged: onSearchChanged,
// // //                   decoration: const InputDecoration(
// // //                     hintText: "Search PO or Vendor...",
// // //                     border: InputBorder.none,
// // //                   ),
// // //                 ),
// // //               ),
// // //
// // //               /// 🎤 Mic Inside Search
// // //               GestureDetector(
// // //                 onTap: onMicPressed,
// // //                 child: Container(
// // //                   padding: const EdgeInsets.all(6),
// // //                   decoration: const BoxDecoration(
// // //                     color: Colors.white,
// // //                     shape: BoxShape.circle,
// // //                   ),
// // //                   child: const Icon(
// // //                     Icons.mic,
// // //                     color: Colors.black,
// // //                   ),
// // //                 ),
// // //               ),
// // //             ],
// // //           ),
// // //         ),
// // //
// // //         const SizedBox(height: 16),
// // //
// // //         /// Title
// // //         const Text(
// // //           "Purchase Orders",
// // //           style: TextStyle(
// // //             fontSize: 20,
// // //             fontWeight: FontWeight.bold,
// // //           ),
// // //         ),
// // //
// // //         const SizedBox(height: 10),
// // //
// // //         /// Tabs (PO List / Clarifications)
// // //         Row(
// // //           children: [
// // //
// // //             /// PO List
// // //             GestureDetector(
// // //               onTap: () => onTabChanged(0),
// // //               child: Column(
// // //                 children: [
// // //                   Text(
// // //                     "≡  PO List",
// // //                     style: TextStyle(
// // //                       color: selectedTab == 0
// // //                           ? Colors.black
// // //                           : Colors.grey,
// // //                       fontWeight: selectedTab == 0
// // //                           ? FontWeight.bold
// // //                           : FontWeight.normal,
// // //                     ),
// // //                   ),
// // //                   const SizedBox(height: 4),
// // //                   if (selectedTab == 0)
// // //                     Container(
// // //                       width: 60,
// // //                       height: 2,
// // //                       color: Colors.blue,
// // //                     ),
// // //                 ],
// // //               ),
// // //             ),
// // //
// // //             const SizedBox(width: 20),
// // //
// // //             /// Clarifications
// // //             GestureDetector(
// // //               onTap: () => onTabChanged(1),
// // //               child: Column(
// // //                 children: [
// // //                   Row(
// // //                     children: [
// // //                       Text(
// // //                         "💬 Clarifications",
// // //                         style: TextStyle(
// // //                           color: selectedTab == 1
// // //                               ? Colors.black
// // //                               : Colors.grey,
// // //                           fontWeight: selectedTab == 1
// // //                               ? FontWeight.bold
// // //                               : FontWeight.normal,
// // //                         ),
// // //                       ),
// // //
// // //                       const SizedBox(width: 6),
// // //
// // //                       Container(
// // //                         padding: const EdgeInsets.symmetric(
// // //                           horizontal: 6,
// // //                           vertical: 2,
// // //                         ),
// // //                         decoration: BoxDecoration(
// // //                           color: Colors.red,
// // //                           borderRadius: BorderRadius.circular(12),
// // //                         ),
// // //                         child: Text(
// // //                           clarificationCount.toString(),
// // //                           style: const TextStyle(
// // //                             color: Colors.white,
// // //                             fontSize: 12,
// // //                           ),
// // //                         ),
// // //                       ),
// // //                     ],
// // //                   ),
// // //
// // //                   const SizedBox(height: 4),
// // //
// // //                   if (selectedTab == 1)
// // //                     Container(
// // //                       width: 100,
// // //                       height: 2,
// // //                       color: Colors.blue,
// // //                     ),
// // //                 ],
// // //               ),
// // //             ),
// // //           ],
// // //         ),
// // //       ],
// // //     ),
// // //   );
// // // }
// // //
// // // /// 🔹 Circle Icon Widget
// // // Widget buildCircleIcon(IconData icon) {
// // //   return CircleAvatar(
// // //     backgroundColor: Colors.white,
// // //     child: Icon(icon, color: Colors.black),
// // //   );
// // // }
// // // void showThemeDialog(BuildContext context) {
// // //   showDialog(
// // //     context: context,
// // //     builder: (context) {
// // //       return AlertDialog(
// // //         title: const Text("Select Theme"),
// // //         content: Column(
// // //           mainAxisSize: MainAxisSize.min,
// // //           children: [
// // //
// // //             ListTile(
// // //               leading: const Icon(Icons.light_mode),
// // //               title: const Text("Light Theme"),
// // //               onTap: () {
// // //                 ThemeController.setLight();
// // //                 Navigator.pop(context);
// // //               },
// // //             ),
// // //
// // //             ListTile(
// // //               leading: const Icon(Icons.dark_mode),
// // //               title: const Text("Dark Theme"),
// // //               onTap: () {
// // //                 ThemeController.setDark();
// // //                 Navigator.pop(context);
// // //               },
// // //             ),
// // //           ],
// // //         ),
// // //       );
// // //     },
// // //   );
// // // }
// // import 'package:flutter/material.dart';
// // import 'theme_controller.dart';
// //
// // Widget buildTopHeader(
// //     BuildContext context, {   // ✅ FIX: pass context here
// //       required VoidCallback onMicPressed,
// //       required VoidCallback onHomePressed,
// //       required VoidCallback onLogout,
// //       required bool isListening,
// //       required int selectedTab,
// //       required Function(int) onTabChanged,
// //       required Function(String) onSearchChanged,
// //       required TextEditingController searchController,
// //       required int clarificationCount,
// //     }) {
// //   return Container(
// //     padding: const EdgeInsets.all(14),
// //     decoration: BoxDecoration(
// //       color: const Color(0xFFE3F2FD),
// //       borderRadius: BorderRadius.circular(22),
// //     ),
// //     child: Column(
// //       crossAxisAlignment: CrossAxisAlignment.start,
// //       children: [
// //
// //         /// 🔹 Top Row
// //         Row(
// //           children: [
// //             Image.asset(
// //               "lib/models/vosk/logo.jpeg",
// //               height: 36,
// //             ),
// //
// //             const Spacer(),
// //
// //             GestureDetector(
// //               onTap: onHomePressed,
// //               child: buildCircleIcon(Icons.home),
// //             ),
// //
// //             const SizedBox(width: 8),
// //
// //             buildCircleIcon(Icons.notifications),
// //
// //             const SizedBox(width: 8),
// //
// //             /// 👤 Profile Dropdown
// //             PopupMenuButton<String>(
// //               icon: CircleAvatar(
// //                 backgroundColor: Colors.white,
// //                 child: const Icon(Icons.person, color: Colors.black),
// //               ),
// //               shape: RoundedRectangleBorder(
// //                 borderRadius: BorderRadius.circular(12),
// //               ),
// //
// //               onSelected: (value) {
// //                 if (value == "logout") {
// //                   onLogout();
// //                 }
// //
// //                 if (value == "theme") {
// //                   showThemeDialog(context); // ✅ now works
// //                 }
// //               },
// //
// //               itemBuilder: (context) => [
// //                 const PopupMenuItem(
// //                   value: "profile",
// //                   child: Row(
// //                     children: [
// //                       Icon(Icons.person),
// //                       SizedBox(width: 10),
// //                       Text("Profile"),
// //                     ],
// //                   ),
// //                 ),
// //
// //                 const PopupMenuItem(
// //                   value: "theme",
// //                   child: Row(
// //                     children: [
// //                       Icon(Icons.palette),
// //                       SizedBox(width: 10),
// //                       Text("Theme"),
// //                     ],
// //                   ),
// //                 ),
// //
// //                 const PopupMenuItem(
// //                   value: "logout",
// //                   child: Row(
// //                     children: [
// //                       Icon(Icons.logout),
// //                       SizedBox(width: 10),
// //                       Text("Logout"),
// //                     ],
// //                   ),
// //                 ),
// //               ],
// //             ),
// //           ],
// //         ),
// //
// //         const SizedBox(height: 16),
// //
// //         /// 🔍 Search Bar
// //         Container(
// //           height: 48,
// //           padding: const EdgeInsets.symmetric(horizontal: 16),
// //           decoration: BoxDecoration(
// //             color: Colors.white,
// //             borderRadius: BorderRadius.circular(30),
// //             boxShadow: [
// //               BoxShadow(
// //                 color: Colors.black12,
// //                 blurRadius: 4,
// //                 offset: Offset(0, 2),
// //               )
// //             ],
// //           ),
// //           child: Row(
// //             children: [
// //               const Icon(Icons.search, color: Colors.grey),
// //
// //               const SizedBox(width: 8),
// //
// //               Expanded(
// //                 child: TextField(
// //                   controller: searchController,
// //                   onChanged: onSearchChanged,
// //                   decoration: const InputDecoration(
// //                     hintText: "Search PO or Vendor...",
// //                     border: InputBorder.none,
// //                   ),
// //                 ),
// //               ),
// //
// //               GestureDetector(
// //                 onTap: onMicPressed,
// //                 child: Container(
// //                   padding: const EdgeInsets.all(6),
// //                   decoration: const BoxDecoration(
// //                     shape: BoxShape.circle,
// //                   ),
// //                   child: const Icon(
// //                     Icons.mic,
// //                     color: Colors.black,
// //                   ),
// //                 ),
// //               ),
// //             ],
// //           ),
// //         ),
// //
// //         const SizedBox(height: 16),
// //
// //         const Text(
// //           "Purchase Orders",
// //           style: TextStyle(
// //             fontSize: 20,
// //             fontWeight: FontWeight.bold,
// //           ),
// //         ),
// //
// //         const SizedBox(height: 10),
// //
// //         Row(
// //           children: [
// //
// //             GestureDetector(
// //               onTap: () => onTabChanged(0),
// //               child: Column(
// //                 children: [
// //                   Text(
// //                     "≡  PO List",
// //                     style: TextStyle(
// //                       color: selectedTab == 0
// //                           ? Colors.black
// //                           : Colors.grey,
// //                       fontWeight: selectedTab == 0
// //                           ? FontWeight.bold
// //                           : FontWeight.normal,
// //                     ),
// //                   ),
// //
// //                   const SizedBox(height: 4),
// //
// //                   if (selectedTab == 0)
// //                     Container(
// //                       width: 60,
// //                       height: 2,
// //                       color: Colors.blue,
// //                     ),
// //                 ],
// //               ),
// //             ),
// //
// //             const SizedBox(width: 20),
// //
// //             GestureDetector(
// //               onTap: () => onTabChanged(1),
// //               child: Column(
// //                 children: [
// //                   Row(
// //                     children: [
// //                       Text(
// //                         "💬 Clarifications",
// //                         style: TextStyle(
// //                           color: selectedTab == 1
// //                               ? Colors.black
// //                               : Colors.grey,
// //                           fontWeight: selectedTab == 1
// //                               ? FontWeight.bold
// //                               : FontWeight.normal,
// //                         ),
// //                       ),
// //
// //                       const SizedBox(width: 6),
// //
// //                       Container(
// //                         padding: const EdgeInsets.symmetric(
// //                           horizontal: 6,
// //                           vertical: 2,
// //                         ),
// //                         decoration: BoxDecoration(
// //                           color: Colors.red,
// //                           borderRadius: BorderRadius.circular(12),
// //                         ),
// //                         child: Text(
// //                           clarificationCount.toString(),
// //                           style: const TextStyle(
// //                             color: Colors.white,
// //                             fontSize: 12,
// //                           ),
// //                         ),
// //                       ),
// //                     ],
// //                   ),
// //
// //                   const SizedBox(height: 4),
// //
// //                   if (selectedTab == 1)
// //                     Container(
// //                       width: 100,
// //                       height: 2,
// //                       color: Colors.blue,
// //                     ),
// //                 ],
// //               ),
// //             ),
// //           ],
// //         ),
// //       ],
// //     ),
// //   );
// // }
// //
// // /// Circle Icon
// // Widget buildCircleIcon(IconData icon) {
// //   return CircleAvatar(
// //     backgroundColor: Colors.white,
// //     child: Icon(icon, color: Colors.black),
// //   );
// // }
// //
// // /// Theme Dialog
// // void showThemeDialog(BuildContext context) {
// //   showDialog(
// //     context: context,
// //     builder: (context) {
// //       return AlertDialog(
// //         title: const Text("Select Theme"),
// //         content: Column(
// //           mainAxisSize: MainAxisSize.min,
// //           children: [
// //
// //             ListTile(
// //               leading: const Icon(Icons.light_mode),
// //               title: const Text("Light Theme"),
// //               onTap: () {
// //                 ThemeController.setLight();
// //                 Navigator.pop(context);
// //               },
// //             ),
// //
// //             ListTile(
// //               leading: const Icon(Icons.dark_mode),
// //               title: const Text("Dark Theme"),
// //               onTap: () {
// //                 ThemeController.setDark();
// //                 Navigator.pop(context);
// //               },
// //             ),
// //           ],
// //         ),
// //       );
// //     },
// //   );
// // }
// import 'package:flutter/material.dart';
// import 'theme_controller.dart';
//
// Widget buildTopHeader(
//     BuildContext context, {
//       required VoidCallback onMicPressed,
//       required VoidCallback onHomePressed,
//       required VoidCallback onLogout,
//       required bool isListening,
//       required int selectedTab,
//       required Function(int) onTabChanged,
//       required Function(String) onSearchChanged,
//       required TextEditingController searchController,
//       required int clarificationCount,
//     }) {
//
//   bool isDark = Theme.of(context).brightness == Brightness.dark;
//
//   return Container(
//     padding: const EdgeInsets.all(14),
//     decoration: BoxDecoration(
//       color: isDark
//           ? const Color(0xFF1E1E1E)     // Dark header
//           : const Color(0xFFE3F2FD),    // Sky blue header
//       borderRadius: BorderRadius.circular(22),
//     ),
//
//     child: Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//
//         /// 🔹 Top Row
//         Row(
//           children: [
//
//             Image.asset(
//               "lib/models/vosk/logo.jpeg",
//               height: 36,
//             ),
//
//             const Spacer(),
//
//             GestureDetector(
//               onTap: onHomePressed,
//               child: buildCircleIcon(context, Icons.home),
//             ),
//
//             const SizedBox(width: 8),
//
//             buildCircleIcon(context, Icons.notifications),
//
//             const SizedBox(width: 8),
//
//             /// 👤 Profile Dropdown
//             PopupMenuButton<String>(
//               icon: CircleAvatar(
//                 backgroundColor: Theme.of(context).cardColor,
//                 child: Icon(
//                   Icons.person,
//                   color: Theme.of(context).iconTheme.color,
//                 ),
//               ),
//
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(12),
//               ),
//
//               onSelected: (value) {
//
//                 if (value == "logout") {
//                   onLogout();
//                 }
//
//                 if (value == "theme") {
//                   showThemeDialog(context);
//                 }
//
//               },
//
//               itemBuilder: (context) => [
//
//                 const PopupMenuItem(
//                   value: "profile",
//                   child: Row(
//                     children: [
//                       Icon(Icons.person),
//                       SizedBox(width: 10),
//                       Text("Profile"),
//                     ],
//                   ),
//                 ),
//
//                 const PopupMenuItem(
//                   value: "theme",
//                   child: Row(
//                     children: [
//                       Icon(Icons.palette),
//                       SizedBox(width: 10),
//                       Text("Theme"),
//                     ],
//                   ),
//                 ),
//
//                 const PopupMenuItem(
//                   value: "logout",
//                   child: Row(
//                     children: [
//                       Icon(Icons.logout),
//                       SizedBox(width: 10),
//                       Text("Logout"),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//
//         const SizedBox(height: 16),
//
//         /// 🔍 Search Bar
//         Container(
//           height: 48,
//           padding: const EdgeInsets.symmetric(horizontal: 16),
//
//           decoration: BoxDecoration(
//             color: Theme.of(context).cardColor,
//             borderRadius: BorderRadius.circular(30),
//
//             boxShadow: const [
//               BoxShadow(
//                 color: Colors.black12,
//                 blurRadius: 4,
//                 offset: Offset(0, 2),
//               )
//             ],
//           ),
//
//           child: Row(
//             children: [
//
//               Icon(
//                 Icons.search,
//                 color: Theme.of(context).iconTheme.color,
//               ),
//
//               const SizedBox(width: 8),
//
//               Expanded(
//                 child: TextField(
//                   controller: searchController,
//                   onChanged: onSearchChanged,
//
//                   decoration: const InputDecoration(
//                     hintText: "Search PO or Vendor...",
//                     border: InputBorder.none,
//                   ),
//                 ),
//               ),
//
//               GestureDetector(
//                 onTap: onMicPressed,
//
//                 child: Container(
//                   padding: const EdgeInsets.all(6),
//
//                   decoration: const BoxDecoration(
//                     shape: BoxShape.circle,
//                   ),
//
//                   child: Icon(
//                     Icons.mic,
//                     color: Theme.of(context).iconTheme.color,
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//
//         const SizedBox(height: 16),
//
//         /// Title
//         Text(
//           "Purchase Orders",
//           style: TextStyle(
//             fontSize: 20,
//             fontWeight: FontWeight.bold,
//             color: Theme.of(context).textTheme.bodyLarge!.color,
//           ),
//         ),
//
//         const SizedBox(height: 10),
//
//         /// Tabs
//         Row(
//           children: [
//
//             GestureDetector(
//               onTap: () => onTabChanged(0),
//
//               child: Column(
//                 children: [
//
//                   Text(
//                     "≡  PO List",
//                     style: TextStyle(
//                       color: selectedTab == 0
//                           ? Theme.of(context).textTheme.bodyLarge!.color
//                           : Colors.grey,
//
//                       fontWeight: selectedTab == 0
//                           ? FontWeight.bold
//                           : FontWeight.normal,
//                     ),
//                   ),
//
//                   const SizedBox(height: 4),
//
//                   if (selectedTab == 0)
//                     Container(
//                       width: 60,
//                       height: 2,
//                       color: Colors.blue,
//                     ),
//                 ],
//               ),
//             ),
//
//             const SizedBox(width: 20),
//
//             GestureDetector(
//               onTap: () => onTabChanged(1),
//
//               child: Column(
//                 children: [
//
//                   Row(
//                     children: [
//
//                       Text(
//                         "💬 Clarifications",
//                         style: TextStyle(
//                           color: selectedTab == 1
//                               ? Theme.of(context).textTheme.bodyLarge!.color
//                               : Colors.grey,
//
//                           fontWeight: selectedTab == 1
//                               ? FontWeight.bold
//                               : FontWeight.normal,
//                         ),
//                       ),
//
//                       const SizedBox(width: 6),
//
//                       Container(
//                         padding: const EdgeInsets.symmetric(
//                           horizontal: 6,
//                           vertical: 2,
//                         ),
//
//                         decoration: BoxDecoration(
//                           color: Colors.red,
//                           borderRadius: BorderRadius.circular(12),
//                         ),
//
//                         child: Text(
//                           clarificationCount.toString(),
//                           style: const TextStyle(
//                             color: Colors.white,
//                             fontSize: 12,
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//
//                   const SizedBox(height: 4),
//
//                   if (selectedTab == 1)
//                     Container(
//                       width: 100,
//                       height: 2,
//                       color: Colors.blue,
//                     ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ],
//     ),
//   );
// }
//
// /// Circle Icon
// Widget buildCircleIcon(BuildContext context, IconData icon) {
//
//   return CircleAvatar(
//     backgroundColor: Theme.of(context).cardColor,
//
//     child: Icon(
//       icon,
//       color: Theme.of(context).iconTheme.color,
//     ),
//   );
// }
//
// /// Theme Dialog
// void showThemeDialog(BuildContext context) {
//
//   showDialog(
//     context: context,
//
//     builder: (context) {
//
//       return AlertDialog(
//
//         title: const Text("Select Theme"),
//
//         content: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//
//             ListTile(
//               leading: const Icon(Icons.light_mode),
//               title: const Text("Light Theme"),
//
//               onTap: () {
//                 ThemeController.setLight();
//                 Navigator.pop(context);
//               },
//             ),
//
//             ListTile(
//               leading: const Icon(Icons.dark_mode),
//               title: const Text("Dark Theme"),
//
//               onTap: () {
//                 ThemeController.setDark();
//                 Navigator.pop(context);
//               },
//             ),
//           ],
//         ),
//       );
//     },
//   );
// }
import 'package:flutter/material.dart';
import 'theme_controller.dart';

Widget buildTopHeader(
    BuildContext context, {
      required VoidCallback onMicPressed,
      required VoidCallback onHomePressed,
      required VoidCallback onLogout,
      required bool isListening,
      required int selectedTab,
      required Function(int) onTabChanged,
      required Function(String) onSearchChanged,
      required TextEditingController searchController,
      required int clarificationCount,
    }) {

  bool isDark = Theme.of(context).brightness == Brightness.dark;

  return Container(
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(
      color: isDark
          ? const Color(0xFF1E1E1E).withOpacity(0.85)
          : Colors.white.withOpacity(0.85),
      borderRadius: BorderRadius.circular(22),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        /// 🔹 Top Row
        Row(
          children: [

            Image.asset(
              "lib/models/vosk/logo.jpeg",
              height: 36,
            ),

            const Spacer(),

            GestureDetector(
              onTap: onHomePressed,
              child: buildCircleIcon(context, Icons.home),
            ),

            const SizedBox(width: 8),

            buildCircleIcon(context, Icons.notifications),

            const SizedBox(width: 8),

            /// 👤 Profile Dropdown
            PopupMenuButton<String>(
              icon: CircleAvatar(
                backgroundColor: isDark
                    ? const Color(0xFF2A2A2A)
                    : Colors.white, // ✅ FIX
                child: Icon(
                  Icons.person,
                  color: isDark ? Colors.white : Colors.black,
                ),
              ),

              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),

              onSelected: (value) {

                if (value == "logout") {
                  onLogout();
                }

                if (value == "theme") {
                  showThemeDialog(context);
                }

              },

              itemBuilder: (context) => [

                const PopupMenuItem(
                  value: "profile",
                  child: Row(
                    children: [
                      Icon(Icons.person),
                      SizedBox(width: 10),
                      Text("Profile"),
                    ],
                  ),
                ),

                const PopupMenuItem(
                  value: "theme",
                  child: Row(
                    children: [
                      Icon(Icons.palette),
                      SizedBox(width: 10),
                      Text("Theme"),
                    ],
                  ),
                ),

                const PopupMenuItem(
                  value: "logout",
                  child: Row(
                    children: [
                      Icon(Icons.logout),
                      SizedBox(width: 10),
                      Text("Logout"),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),

        const SizedBox(height: 16),

        /// 🔍 Search Bar
        Container(
          height: 48,
          padding: const EdgeInsets.symmetric(horizontal: 16),

          decoration: BoxDecoration(
            color: isDark
                ? const Color(0xFF2A2A2A)
                : Colors.white, // ✅ FIX
            borderRadius: BorderRadius.circular(30),

            boxShadow: const [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 4,
                offset: Offset(0, 2),
              )
            ],
          ),

          child: Row(
            children: [

              Icon(
                Icons.search,
                color: isDark ? Colors.white70 : Colors.grey,
              ),

              const SizedBox(width: 8),

              Expanded(
                child: TextField(
                  controller: searchController,
                  onChanged: onSearchChanged,

                  decoration: const InputDecoration(
                    hintText: "Search PO or Vendor...",
                    border: InputBorder.none,
                  ),
                ),
              ),

              GestureDetector(
                onTap: onMicPressed,

                child: Container(
                  padding: const EdgeInsets.all(6),
                  child: Icon(
                    Icons.mic,
                    color: isDark ? Colors.white : Colors.black,
                  ),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 16),

        /// Title
        Text(
          "Purchase Orders",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: isDark ? Colors.white : Colors.black,
          ),
        ),

        const SizedBox(height: 10),

        /// Tabs
        Row(
          children: [

            GestureDetector(
              onTap: () => onTabChanged(0),
              child: Column(
                children: [

                  Text(
                    "≡  PO List",
                    style: TextStyle(
                      color: selectedTab == 0
                          ? (isDark ? Colors.white : Colors.black)
                          : Colors.grey,
                      fontWeight: selectedTab == 0
                          ? FontWeight.bold
                          : FontWeight.normal,
                    ),
                  ),

                  const SizedBox(height: 4),

                  if (selectedTab == 0)
                    Container(
                      width: 60,
                      height: 2,
                      color: Colors.blue,
                    ),
                ],
              ),
            ),

            const SizedBox(width: 20),

            GestureDetector(
              onTap: () => onTabChanged(1),
              child: Column(
                children: [

                  Row(
                    children: [

                      Text(
                        "💬 Clarifications",
                        style: TextStyle(
                          color: selectedTab == 1
                              ? (isDark ? Colors.white : Colors.black)
                              : Colors.grey,
                          fontWeight: selectedTab == 1
                              ? FontWeight.bold
                              : FontWeight.normal,
                        ),
                      ),

                      const SizedBox(width: 6),

                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),

                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(12),
                        ),

                        child: Text(
                          clarificationCount.toString(),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 4),

                  if (selectedTab == 1)
                    Container(
                      width: 100,
                      height: 2,
                      color: Colors.blue,
                    ),
                ],
              ),
            ),
          ],
        ),
      ],
    ),
  );
}

/// Circle Icon
Widget buildCircleIcon(BuildContext context, IconData icon) {

  bool isDark = Theme.of(context).brightness == Brightness.dark;

  return CircleAvatar(
    backgroundColor: isDark
        ? const Color(0xFF2A2A2A)
        : Colors.white, // ✅ FIX

    child: Icon(
      icon,
      color: isDark ? Colors.white : Colors.black,
    ),
  );
}

/// Theme Dialog
void showThemeDialog(BuildContext context) {

  showDialog(
    context: context,

    builder: (context) {

      return AlertDialog(

        title: const Text("Select Theme"),

        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [

            ListTile(
              leading: const Icon(Icons.light_mode),
              title: const Text("Light Theme"),

              onTap: () {
                ThemeController.setLight();
                Navigator.pop(context);
              },
            ),

            ListTile(
              leading: const Icon(Icons.dark_mode),
              title: const Text("Dark Theme"),

              onTap: () {
                ThemeController.setDark();
                Navigator.pop(context);
              },
            ),
          ],
        ),
      );
    },
  );
}