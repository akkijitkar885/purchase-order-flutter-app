import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

// class PoPdfScreen extends StatelessWidget {
//   final String poNumber;
//   final File file;
//
//   const PoPdfScreen({super.key, required this.file, required this.poNumber});
//
//   // Same credentials used for API
//   static const String username = "MSBCON_CO";
//   static const String password = "Mindsharebio@2025";
//
//   String get basicAuth {
//     final creds = base64Encode(utf8.encode('$username:$password'));
//     return 'Basic $creds';
//   }
//
//   @override
//   Widget build(BuildContext context) {
//
//     // Example SAP PDF endpoint (adjust if needed)
//     final pdfUrl =
//         "https://192.168.10.33:44300/sap/opu/odata/sap/ZPO_REL_TEST_ODATA_SRV/zpo_relSet('$poNumber')/\$value?sap-client=110";
//
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("PO $poNumber"),
//       ),
//       body: SfPdfViewer.file(file),
//     );
//   }
// }

class PoPdfScreen extends StatelessWidget {
  final File file;
  final String poNumber;

  const PoPdfScreen({
    super.key,
    required this.file,
    required this.poNumber,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("PO $poNumber"),
      ),
      body: SfPdfViewer.file(file),
    );
  }
}
