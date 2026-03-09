// // import 'package:flutter/material.dart';
// //
// // class VendorTable extends StatelessWidget {
// //
// //   final List vendors;
// //
// //   const VendorTable({super.key, required this.vendors});
// //
// //   @override
// //   Widget build(BuildContext context) {
// //
// //     if (vendors.isEmpty) {
// //       return const Text("No vendor data");
// //     }
// //
// //     return Card(
// //       elevation: 3,
// //       child: SingleChildScrollView(
// //         scrollDirection: Axis.horizontal,
// //         child: DataTable(
// //
// //           columns: const [
// //             DataColumn(label: Text("Vendor")),
// //             DataColumn(label: Text("Material")),
// //             DataColumn(label: Text("Delay Days")),
// //             DataColumn(label: Text("Score")),
// //           ],
// //
// //           rows: vendors.map<DataRow>((v) {
// //
// //             String vendor =
// //                 v["Vendor"]?.toString() ?? "";
// //
// //             String material =
// //                 v["Material"]?.toString() ?? "";
// //
// //             String delay =
// //                 v["DelayDays"]?.toString() ?? "0";
// //
// //             String score =
// //                 v["Score"]?.toString() ?? "0";
// //
// //             return DataRow(
// //               cells: [
// //
// //                 DataCell(Text(vendor)),
// //                 DataCell(Text(material)),
// //                 DataCell(Text(delay)),
// //                 DataCell(Text(score)),
// //
// //               ],
// //             );
// //
// //           }).toList(),
// //         ),
// //       ),
// //     );
// //   }
// // }
// //
// //   Widget ratingStars(double rating) {
// //     int stars = rating.round();
// //
// //     return Row(
// //       children: List.generate(
// //         5,
// //             (index) => Icon(
// //           index < stars ? Icons.star : Icons.star_border,
// //           color: Colors.amber,
// //           size: 16,
// //         ),
// //       ),
// //     );
// //   }
// import 'package:flutter/material.dart';
//
// class VendorTable extends StatelessWidget {
//   final List vendors;
//
//   const VendorTable({super.key, required this.vendors});
//
//   /// ⭐ Build star rating
//   Widget ratingStars(double rating) {
//     int stars = rating.round();
//
//     return Row(
//       children: List.generate(
//         5,
//             (index) => Icon(
//           index < stars ? Icons.star : Icons.star_border,
//           color: Colors.amber,
//           size: 16,
//         ),
//       ),
//     );
//   }
//
//   /// ⭐ Calculate vendor rating (same logic Angular usually uses)
//   double calculateRating(double delay, double rejection) {
//     double score = 100 - delay - rejection;
//
//     if (score >= 80) return 5;
//     if (score >= 60) return 4;
//     if (score >= 40) return 3;
//     if (score >= 20) return 2;
//     return 1;
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     if (vendors.isEmpty) {
//       return const Text("No vendor data");
//     }
//
//     return Card(
//       elevation: 3,
//       child: SingleChildScrollView(
//         scrollDirection: Axis.horizontal,
//         child: DataTable(
//           columns: const [
//             DataColumn(label: Text("SR")),
//             DataColumn(label: Text("Vendor")),
//             DataColumn(label: Text("Delay %")),
//             DataColumn(label: Text("Rejection %")),
//             DataColumn(label: Text("Rate Average")),
//             DataColumn(label: Text("Vendor Rating")),
//           ],
//           rows: vendors.asMap().entries.map<DataRow>((entry) {
//             int index = entry.key;
//             var v = entry.value;
//
//             double delay =
//                 double.tryParse(v["AvgDelayDays"]?.toString() ?? "0") ?? 0;
//
//             double rejection =
//                 double.tryParse(v["RejectionsPct"]?.toString() ?? "0") ?? 0;
//
//             double rate =
//                 double.tryParse(v["Rate"]?.toString() ?? "0") ?? 0;
//
//             double rating = calculateRating(delay, rejection);
//
//             return DataRow(
//               cells: [
//                 DataCell(Text("V${index + 1}")),
//
//                 DataCell(Text(
//                   v["VendorName"] ?? "",
//                   style: const TextStyle(fontWeight: FontWeight.w500),
//                 )),
//
//                 DataCell(Text(
//                   "${delay.toStringAsFixed(0)}%",
//                   style: const TextStyle(color: Colors.red),
//                 )),
//
//                 DataCell(Text(
//                   "${rejection.toStringAsFixed(0)}%",
//                   style: const TextStyle(color: Colors.green),
//                 )),
//
//                 DataCell(Text(rate.toString())),
//
//                 DataCell(ratingStars(rating)),
//               ],
//             );
//           }).toList(),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';

class VendorTable extends StatelessWidget {
  final List vendors;

  const VendorTable({super.key, required this.vendors});

  Widget ratingStars(double rating) {
    int stars = rating.round();

    return Row(
      children: List.generate(
        5,
            (index) => Icon(
          index < stars ? Icons.star : Icons.star_border,
          color: Colors.amber,
          size: 12,
        ),
      ),
    );
  }

  double calculateRating(double delay, double rejection) {
    double score = 100 - delay - rejection;

    if (score >= 80) return 5;
    if (score >= 60) return 4;
    if (score >= 40) return 3;
    if (score >= 20) return 2;
    return 1;
  }

  @override
  Widget build(BuildContext context) {
    if (vendors.isEmpty) {
      return const Text("No vendor data");
    }

    return Card(
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(6),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: DataTable(
            columnSpacing: 10,
            dataRowMinHeight: 32,
            headingRowHeight: 34,
            columns: const [
              DataColumn(label: Text("SR", style: TextStyle(fontSize: 11))),
              DataColumn(label: Text("Vendor", style: TextStyle(fontSize: 11))),
              DataColumn(label: Text("Delay%", style: TextStyle(fontSize: 11))),
              DataColumn(label: Text("Rej%", style: TextStyle(fontSize: 11))),
              DataColumn(label: Text("Rate", style: TextStyle(fontSize: 11))),
              DataColumn(label: Text("Rating", style: TextStyle(fontSize: 11))),
            ],
            rows: vendors.asMap().entries.map((entry) {
              int index = entry.key;
              var v = entry.value;

              double delay =
                  double.tryParse(v["AvgDelayDays"]?.toString() ?? "0") ?? 0;

              double rejection =
                  double.tryParse(v["RejectionsPct"]?.toString() ?? "0") ?? 0;

              double rate =
                  double.tryParse(v["Rate"]?.toString() ?? "0") ?? 0;

              double rating = calculateRating(delay, rejection);

              return DataRow(
                cells: [
                  DataCell(Text("V${index + 1}", style: const TextStyle(fontSize: 11))),

                  DataCell(
                    SizedBox(
                      width: 150,
                      child: Text(
                        v["VendorName"] ?? "",
                        style: const TextStyle(fontSize: 11),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),

                  DataCell(Text("${delay.toStringAsFixed(0)}%", style: const TextStyle(fontSize: 11, color: Colors.red))),

                  DataCell(Text("${rejection.toStringAsFixed(0)}%", style: const TextStyle(fontSize: 11, color: Colors.green))),

                  DataCell(Text(rate.toString(), style: const TextStyle(fontSize: 11))),

                  DataCell(ratingStars(rating)),
                ],
              );
            }).toList(),
          ),
        ),
      ),
    );
  }
}