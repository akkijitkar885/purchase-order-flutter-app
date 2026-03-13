// import 'package:flutter/material.dart';
//
// Widget buildTopHeader() {
//   return Container(
//     padding: const EdgeInsets.all(12),
//     decoration: BoxDecoration(
//       borderRadius: BorderRadius.circular(20),
//       gradient: const LinearGradient(
//         colors: [
//           Color(0xFFFFF1D6),
//           Color(0xFFFFB851),
//         ],
//         begin: Alignment.topLeft,
//         end: Alignment.bottomRight,
//       ),
//       boxShadow: [
//         BoxShadow(
//           color: Colors.black12,
//           blurRadius: 6,
//           offset: Offset(0, 3),
//         ),
//       ],
//     ),
//
//     child: Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//
//         // Top Row (Logo + Icons)
//         Row(
//           children: [
//             const Text(
//               "MindShare",
//               style: TextStyle(
//                 fontSize: 20,
//                 fontWeight: FontWeight.bold,
//                 color: Colors.blue,
//               ),
//             ),
//             const Spacer(),
//
//             buildCircleIcon(Icons.home),
//             const SizedBox(width: 8),
//             buildCircleIcon(Icons.notifications),
//             const SizedBox(width: 8),
//             buildCircleIcon(Icons.person),
//           ],
//         ),
//
//         const SizedBox(height: 12),
//
//         // Search + Speak row
//         Row(
//           children: [
//             Expanded(
//               child: Container(
//                 padding: const EdgeInsets.symmetric(horizontal: 16),
//                 height: 45,
//                 decoration: BoxDecoration(
//                   color: const Color(0xFFFFE5C8),
//                   borderRadius: BorderRadius.circular(25),
//                 ),
//                 child: const Row(
//                   children: [
//                     Icon(Icons.search, color: Colors.grey),
//                     SizedBox(width: 10),
//                     Text("Search...", style: TextStyle(color: Colors.grey)),
//                   ],
//                 ),
//               ),
//             ),
//             const SizedBox(width: 10),
//
//             Container(
//               height: 45,
//               padding: const EdgeInsets.symmetric(horizontal: 18),
//               decoration: BoxDecoration(
//                 color: Colors.orange,
//                 borderRadius: BorderRadius.circular(25),
//               ),
//               child: const Row(
//                 children: [
//                   Icon(Icons.mic, color: Colors.black),
//                   SizedBox(width: 6),
//                   Text("Speak", style: TextStyle(fontWeight: FontWeight.bold)),
//                 ],
//               ),
//             )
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
//         // Tabs
//         Row(
//           children: [
//             Column(
//               children: const [
//                 Text("≡  PO List", style: TextStyle(color: Colors.black)),
//                 SizedBox(height: 4),
//                 SizedBox(
//                   width: 60,
//                   height: 2,
//                   child: ColoredBox(color: Colors.blue),
//                 )
//               ],
//             ),
//
//             const SizedBox(width: 20),
//
//             Row(
//               children: [
//                 const Text("💬 Clarifications"),
//                 const SizedBox(width: 6),
//                 Container(
//                   padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
//                   decoration: BoxDecoration(
//                     color: Colors.red,
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                   child: const Text(
//                     "10",
//                     style: TextStyle(color: Colors.white, fontSize: 12),
//                   ),
//                 )
//               ],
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
/*import 'package:flutter/material.dart';

Widget buildTopHeader({
  required VoidCallback onMicPressed,
  required VoidCallback onHomePressed,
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

        // 🔹 Top Row (Logo + Icons)
        Row(
          children: [
            Image.asset(
              "lib/models/vosk/logo.jpeg",
              height: 36,
            ),
            const Spacer(),

            // 🏠 HOME BUTTON (NOW WORKING)
            GestureDetector(
              onTap: onHomePressed,
              child: buildCircleIcon(Icons.home),
            ),

            const SizedBox(width: 8),
            buildCircleIcon(Icons.notifications),
            const SizedBox(width: 8),
            buildCircleIcon(Icons.person),
          ],
        ),

        const SizedBox(height: 14),

        // 🔍 Search + 🎤 Speak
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
                child: const Row(
                  children: [
                    Icon(Icons.search, color: Colors.grey),
                    SizedBox(width: 8),
                    Text("Search...", style: TextStyle(color: Colors.grey)),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 10),

  //my code for speaker

  GestureDetector(
  onTap: onMicPressed,
  child: Container(
  height: 45,
  width: 45,
  decoration: BoxDecoration(
  color: Colors.orange,
  shape: BoxShape.circle,
  ),
  child: const Icon(Icons.mic, color: Colors.black),
  ),
  ),
          /*  GestureDetector(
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
                    Text("Speak", style: TextStyle(fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            ),
          ],
        ),*/

        const SizedBox(height: 16),

        const Text(
          "Purchase Orders",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),

        const SizedBox(height: 10),

        // Tabs
        Row(
          children: [
            Column(
              children: const [
                Text("≡  PO List", style: TextStyle(color: Colors.black)),
                SizedBox(height: 4),
                SizedBox(
                  width: 60,
                  height: 2,
                  child: ColoredBox(color: Colors.blue),
                ),
              ],
            ),
            const SizedBox(width: 20),

            Row(
              children: [
                const Text("💬 Clarifications"),
                const SizedBox(width: 6),
                Container(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Text("7",
                      style: TextStyle(color: Colors.white, fontSize: 12)),
                )
              ],
            )
          ],
        )
      ],
    ),
  );
    ];
  );
}

Widget buildCircleIcon(IconData icon) {
  return CircleAvatar(
    backgroundColor: Colors.pink.shade50,
    child: Icon(icon, color: Colors.black),
  );
}
*/
import 'package:flutter/material.dart';

Widget buildTopHeader({
  required VoidCallback onMicPressed,
  required VoidCallback onHomePressed,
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

        // 🔹 Top Row (Logo + Icons)
        Row(
          children: [
            Image.asset(
              "lib/models/vosk/logo.jpeg",
              height: 36,
            ),
            const Spacer(),

            GestureDetector(
              onTap: onHomePressed,
              child: buildCircleIcon(Icons.home),
            ),

            const SizedBox(width: 8),
            buildCircleIcon(Icons.notifications),

            const SizedBox(width: 8),
            buildCircleIcon(Icons.person),
          ],
        ),

        const SizedBox(height: 14),

        // 🔍 Search + 🎤 Mic Button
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
                child: const Row(
                  children: [
                    Icon(Icons.search, color: Colors.grey),
                    SizedBox(width: 8),
                    Text(
                      "Search PO or Vendor",
                      style: TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(width: 10),

            // 🎤 Mic Button (Small Circle)
            GestureDetector(
              onTap: onMicPressed,
              child: Container(
                height: 45,
                width: 45,
                decoration: const BoxDecoration(
                  color: Colors.orange,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.mic, color: Colors.black),
              ),
            ),
          ],
        ),

        const SizedBox(height: 16),

        const Text(
          "Purchase Orders",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),

        const SizedBox(height: 10),

        // Tabs
        Row(
          children: [
            Column(
              children: const [
                Text("≡  PO List", style: TextStyle(color: Colors.black)),
                SizedBox(height: 4),
                SizedBox(
                  width: 60,
                  height: 2,
                  child: ColoredBox(color: Colors.blue),
                ),
              ],
            ),

            const SizedBox(width: 20),

            Row(
              children: [
                const Text("💬 Clarifications"),
                const SizedBox(width: 6),

                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Text(
                    "7",
                    style: TextStyle(color: Colors.white, fontSize: 12),
                  ),
                )
              ],
            )
          ],
        ),
      ],
    ),
  );
}

Widget buildCircleIcon(IconData icon) {
  return CircleAvatar(
    backgroundColor: Colors.pink.shade50,
    child: Icon(icon, color: Colors.black),
  );
}