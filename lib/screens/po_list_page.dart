import 'package:flutter/material.dart';

Widget buildTopHeader() {
  return Container(
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: const Color(0xFFFFF4FF),
      borderRadius: BorderRadius.circular(20),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        // Top Row (Logo + Icons)
        Row(
          children: [
            const Text(
              "mindShare",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
            const Spacer(),

            buildCircleIcon(Icons.home),
            const SizedBox(width: 8),
            buildCircleIcon(Icons.notifications),
            const SizedBox(width: 8),
            buildCircleIcon(Icons.person),
          ],
        ),

        const SizedBox(height: 12),

        // Search + Speak row
        Row(
          children: [
            Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                height: 45,
                decoration: BoxDecoration(
                  color: const Color(0xFFFFE5C8),
                  borderRadius: BorderRadius.circular(25),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.search, color: Colors.grey),
                    SizedBox(width: 10),
                    Text("Search...", style: TextStyle(color: Colors.grey)),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 10),

            Container(
              height: 45,
              padding: const EdgeInsets.symmetric(horizontal: 18),
              decoration: BoxDecoration(
                color: Colors.orange,
                borderRadius: BorderRadius.circular(25),
              ),
              child: const Row(
                children: [
                  Icon(Icons.mic, color: Colors.black),
                  SizedBox(width: 6),
                  Text("Speak", style: TextStyle(fontWeight: FontWeight.bold)),
                ],
              ),
            )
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
                Text("≡  PO List", style: TextStyle(color: Colors.blue)),
                SizedBox(height: 4),
                SizedBox(
                  width: 60,
                  height: 2,
                  child: ColoredBox(color: Colors.blue),
                )
              ],
            ),

            const SizedBox(width: 20),

            Row(
              children: [
                const Text("💬 Clarifications"),
                const SizedBox(width: 6),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Text(
                    "10",
                    style: TextStyle(color: Colors.white, fontSize: 12),
                  ),
                )
              ],
            )
          ],
        )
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
