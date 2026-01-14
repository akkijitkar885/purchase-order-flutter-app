import 'package:flutter/material.dart';
import 'po_list_page.dart';


class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FF),
      appBar: AppBar(
        title: const Text("PO Management System"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Select a module to continue",
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 20),

            dashboardTile(
              title: "PO Approve/Reject",
              subtitle: "Review and approve pending purchase orders",
              icon: Icons.check_circle,
              color: Colors.green,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const POListPage()),
                );
              },
            ),


            dashboardTile(
              title: "PO List & Search",
              subtitle: "View and search all purchase orders",
              icon: Icons.search,
              color: Colors.blue,
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("PO List clicked")),
                );
              },
            ),

            dashboardTile(
              title: "PO Analytics",
              subtitle: "Dashboard & reports (Coming Soon)",
              icon: Icons.lock,
              color: Colors.grey,
              disabled: true,
            ),

            dashboardTile(
              title: "Vendor Performance",
              subtitle: "Track vendor delivery & quality",
              icon: Icons.bar_chart,
              color: Colors.grey,
              disabled: true,
            ),
          ],
        ),
      ),
    );
  }

  Widget dashboardTile({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    bool disabled = false,
    VoidCallback? onTap,
  }) {
    return Opacity(
      opacity: disabled ? 0.6 : 1,
      child: GestureDetector(
        onTap: disabled ? null : onTap,
        child: Container(
          margin: const EdgeInsets.only(bottom: 16),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFFFFF4E6),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.orange.shade200),
          ),
          child: Row(
            children: [
              CircleAvatar(
                backgroundColor: color.withOpacity(0.15),
                child: Icon(icon, color: color),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title,
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16)),
                    const SizedBox(height: 4),
                    Text(subtitle,
                        style:
                        const TextStyle(fontSize: 13, color: Colors.grey)),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_ios, size: 16)
            ],
          ),
        ),
      ),
    );
  }
}
