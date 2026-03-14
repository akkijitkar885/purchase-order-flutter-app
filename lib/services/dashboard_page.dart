// // import 'package:flutter/material.dart';
// // import 'po_list_page.dart';
// //
// //
// // class DashboardPage extends StatelessWidget {
// //   const DashboardPage({super.key});
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       backgroundColor: const Color(0xFFF8F9FF),
// //       appBar: AppBar(
// //         title: const Text("PO Management System"),
// //         backgroundColor: Colors.white,
// //         foregroundColor: Colors.black,
// //         elevation: 0,
// //         centerTitle: true,
// //       ),
// //       body: Padding(
// //         padding: const EdgeInsets.all(16),
// //         child: Column(
// //           crossAxisAlignment: CrossAxisAlignment.start,
// //           children: [
// //             const Text(
// //               "Select a module to continue",
// //               style: TextStyle(color: Colors.grey),
// //             ),
// //             const SizedBox(height: 20),
// //
// //             dashboardTile(
// //               title: "PO Approve/Reject",
// //               subtitle: "Review and approve pending purchase orders",
// //               icon: Icons.check_circle,
// //               color: Colors.green,
// //               onTap: () {
// //                 Navigator.push(
// //                   context,
// //                   MaterialPageRoute(builder: (_) => const POListPage()),
// //                 );
// //               },
// //             ),
// //
// //
// //             dashboardTile(
// //               title: "PO List & Search",
// //               subtitle: "View and search all purchase orders",
// //               icon: Icons.search,
// //               color: Colors.blue,
// //               onTap: () {
// //                 ScaffoldMessenger.of(context).showSnackBar(
// //                   const SnackBar(content: Text("PO List clicked")),
// //                 );
// //               },
// //             ),
// //
// //             dashboardTile(
// //               title: "PO Analytics",
// //               subtitle: "Dashboard & reports (Coming Soon)",
// //               icon: Icons.lock,
// //               color: Colors.grey,
// //               disabled: true,
// //             ),
// //
// //             dashboardTile(
// //               title: "Vendor Performance",
// //               subtitle: "Track vendor delivery & quality",
// //               icon: Icons.bar_chart,
// //               color: Colors.grey,
// //               disabled: true,
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// //
// //   Widget dashboardTile({
// //     required String title,
// //     required String subtitle,
// //     required IconData icon,
// //     required Color color,
// //     bool disabled = false,
// //     VoidCallback? onTap,
// //   }) {
// //     return Opacity(
// //       opacity: disabled ? 0.6 : 1,
// //       child: GestureDetector(
// //         onTap: disabled ? null : onTap,
// //         child: Container(
// //           margin: const EdgeInsets.only(bottom: 16),
// //           padding: const EdgeInsets.all(16),
// //           decoration: BoxDecoration(
// //             color: const Color(0xFFFFF4E6),
// //             borderRadius: BorderRadius.circular(20),
// //             border: Border.all(color: Colors.orange.shade200),
// //           ),
// //           child: Row(
// //             children: [
// //               CircleAvatar(
// //                 backgroundColor: color.withOpacity(0.15),
// //                 child: Icon(icon, color: color),
// //               ),
// //               const SizedBox(width: 16),
// //               Expanded(
// //                 child: Column(
// //                   crossAxisAlignment: CrossAxisAlignment.start,
// //                   children: [
// //                     Text(title,
// //                         style: const TextStyle(
// //                             fontWeight: FontWeight.bold, fontSize: 16)),
// //                     const SizedBox(height: 4),
// //                     Text(subtitle,
// //                         style:
// //                         const TextStyle(fontSize: 13, color: Colors.grey)),
// //                   ],
// //                 ),
// //               ),
// //               const Icon(Icons.arrow_forward_ios, size: 16)
// //             ],
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }
//
// /*import 'package:flutter/material.dart';
// import 'po_list_page.dart';
//
// class DashboardPage extends StatelessWidget {
//   const DashboardPage({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF7F9FC),
//       appBar: AppBar(
//         title: const Text("PO Management System"),
//         backgroundColor: Colors.white,
//         foregroundColor: Colors.black,
//         elevation: 0,
//         centerTitle: true,
//       ),
//
//       body: Stack(
//         children: [
//
//           // FULL SCREEN BACKGROUND GRADIENT
//           Positioned.fill(
//             child: Container(
//               decoration: const BoxDecoration(
//                 gradient: LinearGradient(
//                   begin: Alignment.topLeft,
//                   end: Alignment.bottomRight,
//                   colors: [
//                     Color(0xFFF8F9FF),
//                     Color(0xFFEDEFFB),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//
//           // TOP ABSTRACT SHAPE
//           Positioned(
//             top: -120,
//             left: -80,
//             child: Container(
//               width: 260,
//               height: 260,
//               decoration: BoxDecoration(
//                 shape: BoxShape.circle,
//                 color: Colors.purple.withOpacity(0.15),
//               ),
//             ),
//           ),
//
//           // BOTTOM ABSTRACT SHAPE
//           Positioned(
//             bottom: -120,
//             right: -80,
//             child: Container(
//               width: 300,
//               height: 300,
//               decoration: BoxDecoration(
//                 shape: BoxShape.circle,
//                 color: Colors.orange.withOpacity(0.15),
//               ),
//             ),
//           ),
//
//           // MAIN UI
//           Padding(
//             padding: const EdgeInsets.all(16),
//     child: SingleChildScrollView(
//     child: ConstrainedBox(
//     constraints: BoxConstraints(
//     minHeight: MediaQuery.of(context).size.height,
//     ),
//     child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//
//                   const Text(
//                     "Select a module to continue",
//                     style: TextStyle(
//                       color: Colors.grey,
//                       fontSize: 15,
//                     ),
//                   ),
//
//                   const SizedBox(height: 20),
//
//                   dashboardTile(
//                     title: "PO Approve/Reject",
//                     subtitle: "Review and approve pending purchase orders",
//                     icon: Icons.check_circle,
//                     color: Colors.green,
//                     onTap: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                           builder: (_) => const POListPage(),
//                         ),
//                       );
//                     },
//                   ),
//
//                   dashboardTile(
//                     title: "PO List & Search",
//                     subtitle: "View and search all purchase orders",
//                     icon: Icons.search,
//                     color: Colors.blue,
//                     onTap: () {
//                       ScaffoldMessenger.of(context).showSnackBar(
//                         const SnackBar(content: Text("PO List clicked")),
//                       );
//                     },
//                   ),
//
//                   dashboardTile(
//                     title: "PO Analytics",
//                     subtitle: "Dashboard & reports (Coming Soon)",
//                     icon: Icons.lock,
//                     color: Colors.grey,
//                     disabled: true,
//                   ),
//
//                   dashboardTile(
//                     title: "Vendor Performance",
//                     subtitle: "Track vendor delivery & quality",
//                     icon: Icons.bar_chart,
//                     color: Colors.grey,
//                     disabled: true,
//                   ),
//                 ],
//     ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget dashboardTile({
//     required String title,
//     required String subtitle,
//     required IconData icon,
//     required Color color,
//     bool disabled = false,
//     VoidCallback? onTap,
//   }) {
//     return Opacity(
//       opacity: disabled ? 0.6 : 1,
//       child: GestureDetector(
//         onTap: disabled ? null : onTap,
//         child: Container(
//           margin: const EdgeInsets.only(bottom: 16),
//           padding: const EdgeInsets.all(16),
//           decoration: BoxDecoration(
//             color: Colors.white,
//           //  color: const Colors.white,
//             borderRadius: BorderRadius.circular(20),
//             border: Border.all(color: Colors.blue.shade300, width: 1.5),
//           //  border: Border.all(color: Colors.orange.shade200),
//             boxShadow: [
//               BoxShadow(
//                 color: Colors.black.withOpacity(0.06),
//                 blurRadius: 12,
//                 offset: const Offset(0, 6),
//               ),
//             ],
//           ),
//           child: Row(
//             children: [
//               CircleAvatar(
//                 backgroundColor: color.withOpacity(0.15),
//                 child: Icon(icon, color: color),
//               ),
//
//               const SizedBox(width: 16),
//
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       title,
//                       style: const TextStyle(
//                         fontWeight: FontWeight.bold,
//                         fontSize: 16,
//                       ),
//                     ),
//
//                     const SizedBox(height: 4),
//
//                     Text(
//                       subtitle,
//                       style: const TextStyle(
//                         fontSize: 13,
//                         color: Colors.grey,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//
//               const Icon(Icons.arrow_forward_ios, size: 16),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }*/
// import 'package:flutter/material.dart';
// import 'po_list_page.dart';
//
// class DashboardPage extends StatelessWidget {
//   const DashboardPage({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("PO Management System"),
//         backgroundColor: Colors.white,
//         foregroundColor: Colors.black,
//         elevation: 0,
//         centerTitle: true,
//       ),
//
//       body: Stack(
//         children: [
//
//           // BACKGROUND IMAGE
//           Positioned.fill(
//             child: Image.asset(
//               "assets/images/background.png",
//               fit: BoxFit.cover,
//             ),
//           ),
//
//           // Optional light overlay (makes text easier to read)
//           Positioned.fill(
//             child: Container(
//               color: Colors.white.withOpacity(0.65),
//             ),
//           ),
//
//           // TOP ABSTRACT SHAPE
//           Positioned(
//             top: -120,
//             left: -80,
//             child: Container(
//               width: 260,
//               height: 260,
//               decoration: BoxDecoration(
//                 shape: BoxShape.circle,
//                 color: Colors.purple.withOpacity(0.15),
//               ),
//             ),
//           ),
//
//           // BOTTOM ABSTRACT SHAPE
//           Positioned(
//             bottom: -120,
//             right: -80,
//             child: Container(
//               width: 300,
//               height: 300,
//               decoration: BoxDecoration(
//                 shape: BoxShape.circle,
//                 color: Colors.orange.withOpacity(0.15),
//               ),
//             ),
//           ),
//
//           // MAIN UI
//           Padding(
//             padding: const EdgeInsets.all(16),
//             child: SingleChildScrollView(
//               child: ConstrainedBox(
//                 constraints: BoxConstraints(
//                   minHeight: MediaQuery.of(context).size.height,
//                 ),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//
//                     const Text(
//                       "Select a module to continue",
//                       style: TextStyle(
//                         color: Colors.grey,
//                         fontSize: 15,
//                       ),
//                     ),
//
//                     const SizedBox(height: 20),
//
//                     dashboardTile(
//                       title: "PO Approve/Reject",
//                       subtitle: "Review and approve pending purchase orders",
//                       icon: Icons.check_circle,
//                       color: Colors.green,
//                       onTap: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (_) => const POListPage(),
//                           ),
//                         );
//                       },
//                     ),
//
//                     dashboardTile(
//                       title: "PO List & Search",
//                       subtitle: "View and search all purchase orders",
//                       icon: Icons.search,
//                       color: Colors.blue,
//                       onTap: () {
//                         ScaffoldMessenger.of(context).showSnackBar(
//                           const SnackBar(content: Text("PO List clicked")),
//                         );
//                       },
//                     ),
//
//                     dashboardTile(
//                       title: "PO Analytics",
//                       subtitle: "Dashboard & reports (Coming Soon)",
//                       icon: Icons.lock,
//                       color: Colors.grey,
//                       disabled: true,
//                     ),
//
//                     dashboardTile(
//                       title: "Vendor Performance",
//                       subtitle: "Track vendor delivery & quality",
//                       icon: Icons.bar_chart,
//                       color: Colors.grey,
//                       disabled: true,
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget dashboardTile({
//     required String title,
//     required String subtitle,
//     required IconData icon,
//     required Color color,
//     bool disabled = false,
//     VoidCallback? onTap,
//   }) {
//     return Opacity(
//       opacity: disabled ? 0.6 : 1,
//       child: GestureDetector(
//         onTap: disabled ? null : onTap,
//         child: Container(
//           margin: const EdgeInsets.only(bottom: 16),
//           padding: const EdgeInsets.all(16),
//           decoration: BoxDecoration(
//             color: Colors.white,
//             borderRadius: BorderRadius.circular(20),
//             border: Border.all(color: Colors.blue.shade300, width: 1.5),
//             boxShadow: [
//               BoxShadow(
//                 color: Colors.black.withOpacity(0.06),
//                 blurRadius: 12,
//                 offset: const Offset(0, 6),
//               ),
//             ],
//           ),
//           child: Row(
//             children: [
//               CircleAvatar(
//                 backgroundColor: color.withOpacity(0.15),
//                 child: Icon(icon, color: color),
//               ),
//
//               const SizedBox(width: 16),
//
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       title,
//                       style: const TextStyle(
//                         fontWeight: FontWeight.bold,
//                         fontSize: 16,
//                       ),
//                     ),
//
//                     const SizedBox(height: 4),
//
//                     Text(
//                       subtitle,
//                       style: const TextStyle(
//                         fontSize: 13,
//                         color: Colors.grey,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//
//               const Icon(Icons.arrow_forward_ios, size: 16),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'po_list_page.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {

    bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,

      appBar: AppBar(
        title: const Text("PO Management System"),
        backgroundColor: Theme.of(context).cardColor,
        foregroundColor: Theme.of(context).iconTheme.color,
        elevation: 0,
        centerTitle: true,
      ),

      body: Stack(
        children: [

          /// BACKGROUND IMAGE
          Positioned.fill(
            child: Image.asset(
              "assets/images/background.png",
              fit: BoxFit.cover,
            ),
          ),

          /// OVERLAY (changes based on theme)
          Positioned.fill(
            child: Container(
              color: isDark
                  ? Colors.black.withOpacity(0.6)
                  : Colors.white.withOpacity(0.65),
            ),
          ),

          /// TOP ABSTRACT SHAPE
          Positioned(
            top: -120,
            left: -80,
            child: Container(
              width: 260,
              height: 260,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.purple.withOpacity(0.15),
              ),
            ),
          ),

          /// BOTTOM ABSTRACT SHAPE
          Positioned(
            bottom: -120,
            right: -80,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.orange.withOpacity(0.15),
              ),
            ),
          ),

          /// MAIN UI
          Padding(
            padding: const EdgeInsets.all(16),

            child: SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: MediaQuery.of(context).size.height,
                ),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    Text(
                      "Select a module to continue",
                      style: TextStyle(
                        color: Theme.of(context).textTheme.bodyMedium?.color,
                        fontSize: 15,
                      ),
                    ),

                    const SizedBox(height: 20),

                    dashboardTile(
                      context: context,
                      title: "PO Approve/Reject",
                      subtitle: "Review and approve pending purchase orders",
                      icon: Icons.check_circle,
                      color: Colors.green,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const POListPage(),
                          ),
                        );
                      },
                    ),

                    dashboardTile(
                      context: context,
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
                      context: context,
                      title: "PO Analytics",
                      subtitle: "Dashboard & reports (Coming Soon)",
                      icon: Icons.lock,
                      color: Colors.grey,
                      disabled: true,
                    ),

                    dashboardTile(
                      context: context,
                      title: "Vendor Performance",
                      subtitle: "Track vendor delivery & quality",
                      icon: Icons.bar_chart,
                      color: Colors.grey,
                      disabled: true,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget dashboardTile({
    required BuildContext context,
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
            color: Theme.of(context).cardColor,
            borderRadius: BorderRadius.circular(20),

            border: Border.all(
              color: Colors.blue.shade300,
              width: 1.5,
            ),

            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.06),
                blurRadius: 12,
                offset: const Offset(0, 6),
              ),
            ],
          ),

          child: Row(
            children: [

              CircleAvatar(
                backgroundColor: color.withOpacity(0.15),
                child: Icon(
                  icon,
                  color: color,
                ),
              ),

              const SizedBox(width: 16),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [

                    Text(
                      title,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: Theme.of(context)
                            .textTheme
                            .bodyLarge
                            ?.color,
                      ),
                    ),

                    const SizedBox(height: 4),

                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 13,
                        color: Theme.of(context)
                            .textTheme
                            .bodyMedium
                            ?.color,
                      ),
                    ),
                  ],
                ),
              ),

              Icon(
                Icons.arrow_forward_ios,
                size: 16,
                color: Theme.of(context).iconTheme.color,
              )
            ],
          ),
        ),
      ),
    );
  }
}
