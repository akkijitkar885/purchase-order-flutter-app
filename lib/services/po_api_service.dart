import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:http/io_client.dart';
import 'package:path_provider/path_provider.dart';

class PoApiService {

  // Change based on your environment
  static const String baseUrl =
      "https://192.168.10.33:44300/sap/opu/odata/sap/ZPO_REL_TEST_ODATA_SRV";

  static const String username = "MSBCON_CO";
  static const String password = "Msbcon@bio20252025";

  String get basicAuth {
    final creds = base64Encode(utf8.encode('$username:$password'));
    return 'Basic $creds';
  }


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
  // inside PoApiService class
  Future<List<dynamic>> getClarificationPOs() async {
    final response = await http.get(
      Uri.parse("https://192.168.10.33:44300/sap/opu/odata/SAP/ZPO_CHAT_LIST_SRV/POHeaderSet?\$format=json"),
      headers: {
        'Authorization': basicAuth,
        "Accept": "application/json",
      },
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return data['d']['results']; // Standard SAP OData structure
    } else {
      throw Exception('Failed to load Clarifications');
    }
  }


  Future<List<dynamic>> getAllPOs({int top = 100, int skip = 0}) async {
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

  Future<Map<String, String>> getCsrfToken() async {
    final url = Uri.parse(
        "$baseUrl/zpo_relSet?\$format=json&sap-client=110");

    final response = await http.get(
      url,
      headers: {
        'Authorization': basicAuth,
        'x-csrf-token': 'Fetch',
        'Accept': 'application/json',
      },
    );

    if (response.statusCode == 200) {
      final token = response.headers['x-csrf-token'];
      final rawCookie = response.headers['set-cookie'];

      if (token == null || rawCookie == null) {
        throw Exception("Missing CSRF token or Cookie");
      }

      // 🔥 SAP sends MULTIPLE cookies → keep them ALL
      final cookies = rawCookie
          .split(',')
          .map((c) => c.split(';').first)
          .join('; ');

      return {
        'token': token,
        'cookie': cookies,
      };
    } else {
      throw Exception('Failed to fetch CSRF token');
    }
  }


  /// ✅ STEP 2: Approve / Reject PO
  Future<void> updatePoRecord({
    required String poNumber,
    required Map<String, dynamic> data,
    required String csrfToken,
    required String cookie,
  }) async {
    print("Approved PO $poNumber");
    print("Approved PO Dar $data");
    print("Approved PO Csrf token $csrfToken");
    print("Approved PO cookie $cookie");
    final url = Uri.parse("$baseUrl/zpo_relSet('$poNumber')");

    final response = await http.put(
      url,
      headers: {
        'Authorization': basicAuth,
        'X-CSRF-Token': csrfToken,
        'Cookie': cookie,
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
      body: jsonEncode(data),
    );

    if (response.statusCode != 204 && response.statusCode != 200) {
      throw Exception('SAP Update Failed: ${response.body}');
    }
  }
}