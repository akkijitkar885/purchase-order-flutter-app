import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/rejection_model.dart';

class RejectionModelService {
  //authorization
  // 🔹 Credentials (DEV only)
  static const String username = "MSBCON_CO";
  static const String password = "Msbcon@bio20252025";

  static String get basicAuth {
    final creds = base64Encode(utf8.encode('$username:$password'));
    return 'Basic $creds';
  }

  static Future<List<RejectionModel>> fetchRejection(String poNumber) async {
    final url =
        "https://192.168.10.33:44300/sap/opu/odata/sap/ZSTOCK_STK_SRV/ZQTYSet?\$filter=Ebeln eq '$poNumber'&\$format=json";

    final response = await http.get(
      Uri.parse(url),
      headers: {
        "Authorization":basicAuth,
      },
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      List results = data['d']['results'];

      return results.map((e) => RejectionModel.fromJson(e)).toList();
    } else {
      throw Exception("Failed to load rejection data");
    }
  }
}