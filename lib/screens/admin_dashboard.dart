// import 'package:flutter/material.dart';
// import 'manage_users_page.dart';
//
// class AdminDashboard extends StatelessWidget {
//   const AdminDashboard({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Admin Dashboard"),
//         backgroundColor: Colors.deepPurple,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//
//             const Text(
//               "Welcome Admin 👋",
//               style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
//             ),
//
//             const SizedBox(height: 20),
//
//             dashboardCard(
//               icon: Icons.people,
//               title: "Manage Users",
//               color: Colors.blue.shade100,
//               onTap: () {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(builder: (_) => const ManageUsersPage()),
//                 );
//               },
//             ),
//
//             dashboardCard(
//               icon: Icons.settings,
//               title: "System Settings",
//               color: Colors.orange.shade100,
//               onTap: () {},
//             ),
//
//             dashboardCard(
//               icon: Icons.bar_chart,
//               title: "Reports",
//               color: Colors.green.shade100,
//               onTap: () {},
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget dashboardCard({
//     required IconData icon,
//     required String title,
//     required Color color,
//     required VoidCallback onTap,
//   }) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         margin: const EdgeInsets.only(bottom: 14),
//         padding: const EdgeInsets.all(16),
//         decoration: BoxDecoration(
//           color: color,
//           borderRadius: BorderRadius.circular(18),
//         ),
//         child: Row(
//           children: [
//             Icon(icon, size: 30),
//             const SizedBox(width: 14),
//             Text(title, style: const TextStyle(fontSize: 18)),
//             const Spacer(),
//             const Icon(Icons.arrow_forward_ios, size: 16),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'manage_users_page.dart';
import '../services/po_list_page.dart';

class AdminDashboard extends StatelessWidget {
  const AdminDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Admin Dashboard"),
        backgroundColor: Colors.deepPurple,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const Text(
              "Welcome Admin 👋",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),
            dashboardCard(
              icon: Icons.shopping_cart,
              title: "Purchase Orders",
              color: Colors.purple.shade100,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const POListPage()),
                );
              },
            ),

            dashboardCard(
              icon: Icons.people,
              title: "Manage Users",
              color: Colors.blue.shade100,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ManageUsersPage()),
                );
              },
            ),

            dashboardCard(
              icon: Icons.settings,
              title: "System Settings",
              color: Colors.orange.shade100,
              onTap: () {},
            ),

            dashboardCard(
              icon: Icons.bar_chart,
              title: "Reports",
              color: Colors.green.shade100,
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }

  Widget dashboardCard({
    required IconData icon,
    required String title,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Row(
          children: [
            Icon(icon, size: 30),
            const SizedBox(width: 14),
            Text(title, style: const TextStyle(fontSize: 18)),
            const Spacer(),
            const Icon(Icons.arrow_forward_ios, size: 16),
          ],
        ),
      ),
    );
  }
}