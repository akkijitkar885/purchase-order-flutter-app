// import 'package:flutter/material.dart';
//
// class MaterialTable extends StatelessWidget {
//
//   final List<Map<String, dynamic>> perf;
//
//   // const MaterialTable({super.key, required this.perf});
//   final Function(String material) onMaterialClick;
//
//   const MaterialTable({
//     super.key,
//     required this.perf,
//     required this.onMaterialClick,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//
//     if (perf.isEmpty) {
//       return const Text("No Material Performance Data");
//     }
//
//     return Card(
//       child: SingleChildScrollView(
//         scrollDirection: Axis.horizontal,
//         child: DataTable(
//
//           columns: const [
//
//             DataColumn(label: Text("Material")),
//             DataColumn(label: Text("Avg Delay Days")),
//             DataColumn(label: Text("Rejections %")),
//             DataColumn(label: Text("Rate / Unit")),
//             DataColumn(label: Text("Delay Quantity")),
//             DataColumn(label: Text("Total Quantity")),
//             DataColumn(label: Text("Delivery Variance")),
//
//           ],
//
//           rows: perf.asMap().entries.map((entry) {
//
//             int i = entry.key;
//             var p = entry.value;
//             return DataRow(
//               cells: [
//
//                 // DataCell(Text("${p["material"]}")),
//                 DataCell(
//                   GestureDetector(
//                     onTap: () {
//                       onMaterialClick(p["material"]);
//                     },
//                     child: Text(
//                       "${p["material"]}",
//                       style: const TextStyle(
//                         color: Colors.blue,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ),
//                 ),
//
//                 DataCell(Text("${p["avgDelay"]}")),
//
//                 DataCell(Text("${p["rejection"]}%")),
//
//                 DataCell(Text("${p["rate"]}")),
//
//                 DataCell(Text("${p["delayQty"]}")),
//
//                 DataCell(Text("${p["totalQty"]}")),
//
//                 DataCell(Text("${p["variance"]}")),
//
//               ],
//             );
//
//           }).toList(),
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';

class MaterialTable extends StatelessWidget {
  final List<Map<String, dynamic>> perf;
  final Function(String)? onMaterialClick;

  const MaterialTable({
    super.key,
    required this.perf,
    this.onMaterialClick,
  });

  @override
  Widget build(BuildContext context) {
    if (perf.isEmpty) {
      return const Text("No Material Performance Data");
    }

    return Card(
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(6),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: DataTable(
            columnSpacing: 27,
            dataRowMinHeight: 32,
            headingRowHeight: 40,

            columns: const [
              DataColumn(label: Text("Material", style: TextStyle(fontSize: 11,fontWeight: FontWeight.bold))),
              DataColumn(label: Text("Delay", style: TextStyle(fontSize: 11,fontWeight: FontWeight.bold))),
              DataColumn(label: Text("Rej%", style: TextStyle(fontSize: 11,fontWeight: FontWeight.bold))),
              DataColumn(label: Text("Rate", style: TextStyle(fontSize: 11,fontWeight: FontWeight.bold))),
              DataColumn(label: Text("Delay Qty", style: TextStyle(fontSize: 11,fontWeight: FontWeight.bold))),
              DataColumn(label: Text("Total Qty", style: TextStyle(fontSize: 11,fontWeight: FontWeight.bold))),
              DataColumn(label: Text("Del Var", style: TextStyle(fontSize: 11,fontWeight: FontWeight.bold))),
            ],
            rows: perf.map((p) {
              return DataRow(
                cells: [

                  /// Clickable material
                  DataCell(
                    GestureDetector(
                      onTap: () {
                        if (onMaterialClick != null) {
                          onMaterialClick!(p["material"]);
                        }
                      },
                      child: Text(
                        p["material"],
                        style: const TextStyle(
                          fontSize: 11,
                          color: Colors.blue,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  DataCell(Text("${p["avgDelay"]}", style: const TextStyle(fontSize: 11))),
                  DataCell(Text("${p["rejection"]}%", style: const TextStyle(fontSize: 11))),
                  DataCell(Text("${p["rate"]}", style: const TextStyle(fontSize: 11))),
                  DataCell(Text("${p["delayQty"]}", style: const TextStyle(fontSize: 11))),
                  DataCell(Text("${p["totalQty"]}", style: const TextStyle(fontSize: 11))),
                  DataCell(Text("${p["variance"]}", style: const TextStyle(fontSize: 11))),
                ],
              );
            }).toList(),
          ),
        ),
      ),
    );
  }
}