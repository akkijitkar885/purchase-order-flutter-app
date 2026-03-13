// import 'package:flutter/material.dart';
//
// Widget buildTopHeader({
//   required VoidCallback onMicPressed,
//   required VoidCallback onHomePressed,
//   required bool isListening,
//   required int selectedTab, // 0 for PO List, 1 for Clarifications
//   required Function(int) onTabChanged,
//   required Function(String) onSearchChanged,
//   required TextEditingController searchController,
//   required int clarificationCount,
// }) {
//   return Container(
//     padding: const EdgeInsets.all(14),
//     decoration: BoxDecoration(
//       color: const Color(0xFFFFF6FF),
//       borderRadius: BorderRadius.circular(22),
//     ),
//     child: Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//
//         // 🔹 Top Row (Logo + Icons)
//         Row(
//           children: [
//             Image.asset(
//               "lib/models/vosk/logo.jpeg",
//               height: 36,
//             ),
//             const Spacer(),
//
//             // 🏠 HOME BUTTON (NOW WORKING)
//             GestureDetector(
//               onTap: onHomePressed,
//               child: buildCircleIcon(Icons.home),
//             ),
//
//             const SizedBox(width: 8),
//             buildCircleIcon(Icons.notifications),
//             const SizedBox(width: 8),
//             buildCircleIcon(Icons.person),
//           ],
//         ),
//
//         const SizedBox(height: 14),
//
//         // 🔍 Search + 🎤 Speak
//         Row(
//           children: [
//             Expanded(
//               child: Container(
//                 height: 45,
//                 padding: const EdgeInsets.symmetric(horizontal: 16),
//                 decoration: BoxDecoration(
//                   color: const Color(0xFFFFE6C8),
//                   borderRadius: BorderRadius.circular(30),
//                 ),
//                 // child: const Row(
//                 //   children: [
//                 //     Icon(Icons.search, color: Colors.grey),
//                 //     SizedBox(width: 8),
//                 //     Text("Search...", style: TextStyle(color: Colors.grey)),
//                 //   ],
//                 // ),
//                 child: Row(
//                   children: [
//                     const Icon(Icons.search, color: Colors.grey),
//                     const SizedBox(width: 8),
//                     Expanded(
//                       child: TextField(
//                         controller: searchController,
//                         onChanged: onSearchChanged,
//                         decoration: const InputDecoration(
//                           hintText: "Search PO or Vendor...",
//                           border: InputBorder.none,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//             const SizedBox(width: 10),
//
//             GestureDetector(
//               onTap: onMicPressed,
//               child: Container(
//                 height: 45,
//                 padding: const EdgeInsets.symmetric(horizontal: 18),
//                 decoration: BoxDecoration(
//                   color: Colors.orange,
//                   borderRadius: BorderRadius.circular(30),
//                 ),
//                 child: const Row(
//                   children: [
//                     Icon(Icons.mic, color: Colors.black),
//                     SizedBox(width: 6),
//                     Text("Speak", style: TextStyle(fontWeight: FontWeight.bold)),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//
//         const SizedBox(height: 16),
//
//         const Text(
//           "Purchase Orders",
//           style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//         ),
//
//         const SizedBox(height: 10),
//
//       //   new
//         Row(
//           children: [
//             // PO List Tab
//             GestureDetector(
//               onTap: () => onTabChanged(0),
//               child: Column(
//                 children: [
//                   Text("≡  PO List",
//                       style: TextStyle(color: selectedTab == 0 ? Colors.black : Colors.grey, fontWeight: selectedTab == 0 ? FontWeight.bold : FontWeight.normal)),
//                   const SizedBox(height: 4),
//                   if (selectedTab == 0) Container(width: 60, height: 2, color: Colors.blue),
//                 ],
//               ),
//             ),
//             const SizedBox(width: 20),
//
//             // Clarifications Tab
//             GestureDetector(
//               onTap: () => onTabChanged(1),
//               child: Column(
//                 children: [
//                   Row(
//                     children: [
//                       Text("💬 Clarifications",
//                           style: TextStyle(color: selectedTab == 1 ? Colors.black : Colors.grey, fontWeight: selectedTab == 1 ? FontWeight.bold : FontWeight.normal)),
//                       const SizedBox(width: 6),
//                       Container(
//                         padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
//                         decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(12)),
//                         child: Text(
//                             clarificationCount.toString(),
//                             style: const TextStyle(color: Colors.white, fontSize: 12)),
//                       )
//                     ],
//                   ),
//                   const SizedBox(height: 4),
//                   if (selectedTab == 1) Container(width: 100, height: 2, color: Colors.blue),
//                 ],
//               ),
//             )
//           ],
//         )
//       ],
//     ),
//   );
// }
//
// Widget buildCircleIcon(IconData icon) {
//   return CircleAvatar(
//     backgroundColor: Colors.pink.shade50,
//     child: Icon(icon, color: Colors.black),
//   );
// }


import 'package:flutter/material.dart';

Widget buildTopHeader({
  required VoidCallback onMicPressed,
  required VoidCallback onHomePressed,
  required VoidCallback onLogout, // ⭐ added logout
  required bool isListening,
  required int selectedTab,
  required Function(int) onTabChanged,
  required Function(String) onSearchChanged,
  required TextEditingController searchController,
  required int clarificationCount,
}) {
  return Container(
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(
      color: const Color(0xFFFFF6FF),
      borderRadius: BorderRadius.circular(22),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        /// 🔹 Top Row (Logo + Icons)
        Row(
          children: [
            Image.asset(
              "lib/models/vosk/logo.jpeg",
              height: 36,
            ),

            const Spacer(),

            /// 🏠 HOME BUTTON
            GestureDetector(
              onTap: onHomePressed,
              child: buildCircleIcon(Icons.home),
            ),

            const SizedBox(width: 8),

            /// 🔔 Notification Icon
            buildCircleIcon(Icons.notifications),

            const SizedBox(width: 8),

            /// 👤 Profile Dropdown
            PopupMenuButton<String>(
              icon: CircleAvatar(
                backgroundColor: Colors.pink.shade50,
                child: const Icon(Icons.person, color: Colors.black),
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              onSelected: (value) {
                if (value == "logout") {
                  onLogout();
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
                  value: "logout",
                  child: Row(
                    children: [
                      Icon(Icons.logout, color: Colors.red),
                      SizedBox(width: 10),
                      Text("Logout"),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),

        const SizedBox(height: 14),

        /// 🔍 Search + 🎤 Speak
        Row(
          children: [
            Expanded(
              child: Container(
                height: 45,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFE6C8),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.search, color: Colors.grey),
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
                  ],
                ),
              ),
            ),

            const SizedBox(width: 10),

            /// 🎤 Voice Button
            GestureDetector(
              onTap: onMicPressed,
              child: Container(
                height: 45,
                padding: const EdgeInsets.symmetric(horizontal: 18),
                decoration: BoxDecoration(
                  color: Colors.orange,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.mic, color: Colors.black),
                    SizedBox(width: 6),
                    Text(
                      "Speak",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),

        const SizedBox(height: 16),

        /// Title
        const Text(
          "Purchase Orders",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 10),

        /// Tabs (PO List / Clarifications)
        Row(
          children: [

            /// PO List Tab
            GestureDetector(
              onTap: () => onTabChanged(0),
              child: Column(
                children: [
                  Text(
                    "≡  PO List",
                    style: TextStyle(
                      color: selectedTab == 0
                          ? Colors.black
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

            /// Clarifications Tab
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
                              ? Colors.black
                              : Colors.grey,
                          fontWeight: selectedTab == 1
                              ? FontWeight.bold
                              : FontWeight.normal,
                        ),
                      ),

                      const SizedBox(width: 6),

                      /// 🔴 Clarification Count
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

/// 🔹 Circle Icon Widget
Widget buildCircleIcon(IconData icon) {
  return CircleAvatar(
    backgroundColor: Colors.pink.shade50,
    child: Icon(icon, color: Colors.black),
  );
}