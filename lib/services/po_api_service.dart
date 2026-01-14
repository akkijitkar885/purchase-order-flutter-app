import 'dart:convert';
import 'dart:io';
import 'package:http/io_client.dart';
import 'package:path_provider/path_provider.dart';


class PoApiService {

  // Change based on your environment
  static const String baseUrl =
      "https://192.168.10.33:44300/sap/opu/odata/sap/ZPO_REL_TEST_ODATA_SRV";

  static const String username = "MSBCON_CO";
  static const String password = "Mindsharebio@2025";

  String get basicAuth {
    final creds = base64Encode(utf8.encode('$username:$password'));
    return 'Basic $creds';
  }

  // Future<File> downloadPoPdf(String poNumber) async {
  //   // final pdfUrl =
  //   //     "$baseUrl/zpo_relSet('$poNumber')/\$value?sap-client=110";
  //   final pdfUrl =
  //       "https://192.168.10.33:44300/sap/opu/odata/sap/ZPDF_PO_SRV/PopdfCollection('$poNumber')/\$value?sap-client=110";
  //
  //
  //   final client = IOClient(HttpClient()
  //     ..badCertificateCallback = (cert, host, port) => true);
  //
  //   final response = await client.get(
  //     Uri.parse(pdfUrl),
  //     headers: {
  //       "Authorization": basicAuth,
  //       "Accept": "application/pdf",
  //     },
  //   );
  //
  //   print("PDF STATUS: ${response.statusCode}");
  //   print("PDF SIZE: ${response.bodyBytes.length}");
  //   print("PDF FIRST 200 CHARS: ${utf8.decode(response.bodyBytes.take(200).toList())}");
  //
  //
  //   if (response.statusCode == 200) {
  //     final dir = await getTemporaryDirectory();
  //     final file = File("${dir.path}/po_$poNumber.pdf");
  //     await file.writeAsBytes(response.bodyBytes);
  //     return file;
  //   } else {
  //     throw Exception("PDF download failed: ${response.statusCode}");
  //   }
  // }

  Future<File> downloadPoPdf(String poNumber) async {
    final pdfUrl =
        "https://192.168.10.33:44300/sap/opu/odata/sap/ZPDF_PO_SRV/PopdfCollection('$poNumber')/\$value?sap-client=110";

    final client = IOClient(HttpClient()
      ..badCertificateCallback = (cert, host, port) => true);

    final response = await client.get(
      Uri.parse(pdfUrl),
      headers: {
        "Authorization": basicAuth,
        "Accept": "application/pdf",
      },
    );

    print("PDF STATUS: ${response.statusCode}");
    print("PDF SIZE: ${response.bodyBytes.length}");

    if (response.statusCode == 200) {
      final dir = await getTemporaryDirectory();
      final file = File("${dir.path}/po_$poNumber.pdf");

      // ✅ IMPORTANT: write binary directly
      await file.writeAsBytes(response.bodyBytes, flush: true);

      return file;
    } else {
      throw Exception("PDF download failed: ${response.statusCode}");
    }
  }


  Future<List<dynamic>> getAllPOs({int top = 20, int skip = 0}) async {
    final url =
        "$baseUrl/zpo_relSet?\$format=json&sap-client=110&\$top=$top&\$skip=$skip";

    final client = IOClient(HttpClient()
      ..badCertificateCallback = (cert, host, port) => true);

    final response = await client.get(
      Uri.parse(url),
      headers: {
        "Authorization": basicAuth,
        "Accept": "application/json",
      },
    );

    print("STATUS: ${response.statusCode}");
    print("BODY: ${response.body}");

    if (response.statusCode == 200) {

      final data = jsonDecode(response.body);
      return data["d"]["results"];
    } else {
      throw Exception("Failed to load POs: ${response.body}");
    }
  }
}
