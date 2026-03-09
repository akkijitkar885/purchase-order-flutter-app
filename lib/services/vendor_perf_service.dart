import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/vendor_perf_model.dart';

class VendorPerfService {

  static const String username = "MSBCON_CO";
  static const String password = "Msbcon@bio20252025";

  static String get basicAuth {
    final creds = base64Encode(utf8.encode('$username:$password'));
    return 'Basic $creds';
  }

  static Future<List<VendorPerfModel>> fetchVendorPerf(String material) async {
    final url =
        "https://192.168.10.33:44300/sap/opu/odata/sap/Z_VENDOR_PER_SRV/VendorperfSet"
        "?\$filter=Material eq '$material'&\$format=json";

    final response = await http.get(
      Uri.parse(url),
      headers: {
        "Accept": "application/json",
        "Authorization": basicAuth,
      },
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List results = data['d']['results'];

      return results
          .map((e) => VendorPerfModel.fromJson(e))
          .toList();
    } else {
      throw Exception("Failed to load vendor performance");
    }
  }
}