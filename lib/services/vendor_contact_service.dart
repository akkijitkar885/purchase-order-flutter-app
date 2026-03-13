import 'dart:convert';
import 'package:http/http.dart' as http;

class VendorContactService {

  static Future<Map<String, String>> getVendorContact(String poNumber) async {

    final url =
        "https://192.168.10.33:44300/sap/opu/odata/sap/ZPO_VEND_CONTACT_SRV/VendorContactSet('$poNumber')?\$format=json";

    final response = await http.get(
      Uri.parse(url),
      headers: {
        "Authorization": "Basic TXNiY29uX2NvOk1zYmNvbkBiaW8yMDI1MjAyNQ==",
        "Accept": "application/json"
      },
    );

    if (response.statusCode == 200) {

      final data = jsonDecode(response.body);

      final phone = data["d"]["Phone"] ?? "";
      final email = data["d"]["Email"] ?? "";

      return {
        "phone": phone,
        "email": email
      };
    }

    return {
      "phone": "",
      "email": ""
    };
  }
}