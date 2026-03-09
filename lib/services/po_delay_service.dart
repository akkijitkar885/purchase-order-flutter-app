import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/po_delay_model.dart';

class PoDelayService {
  //authorization
  // 🔹 Credentials (DEV only)
  static const String username = "MSBCON_CO";
  static const String password = "Msbcon@bio20252025";

  static String get basicAuth {
    final creds = base64Encode(utf8.encode('$username:$password'));
    return 'Basic $creds';
  }

  // get delay
  static Future<List<PoDelayModel>> fetchDelay(String poNumber) async {
    final url =
        "https://192.168.10.33:44300/sap/opu/odata/sap/ZSTOCK_DET_SRV_SRV/StockDetailSet"
        "?\$filter=Ebeln eq '$poNumber'&\$format=json";

    final response = await http.get(
      Uri.parse(url),
      headers: {
        "Authorization":basicAuth
      },
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List results = data['d']['results'];

      return results
          .map((e) => PoDelayModel.fromJson(e))
          .toList();
    } else {
      throw Exception("Failed to load delay data");
    }
  }
}