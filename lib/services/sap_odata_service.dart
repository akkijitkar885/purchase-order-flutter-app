// import 'dart:convert';
// import 'package:http/http.dart' as http;
//
// class SapOdataService {
//
//   static const baseUrl =
//       "https://192.168.10.33:44300/sap/opu/odata/SAP";
//
//   static const username = "Msbcon_co";
//   static const password = "Msbcon@bio20252025";
//
//   static final auth =
//       "Basic " + base64Encode(utf8.encode("$username:$password"));
//
//   final headers = {
//     "Authorization": auth,
//     "Accept": "application/json"
//   };
//
//   Future<List> _get(String url) async {
//
//     final res = await http.get(Uri.parse(url), headers: headers);
//
//     print("STATUS: ${res.statusCode}");
//     print("BODY: ${res.body}");
//
//     if (res.statusCode != 200) return [];
//
//     final json = jsonDecode(res.body);
//
//     return json["d"]["results"] ?? [];
//   }
//
//   /// 1️⃣ MATERIAL DATA
//   Future<List> getPoMaterials(String po) {
//
//     final url =
//         "$baseUrl/ZPO_TRACKER_SRV/PODetailSet"
//         "?\$filter=Ebeln eq '$po'"
//         "&\$format=json";
//
//     return _get(url);
//   }
//
//   /// 2️⃣ DELAY DATA
//   Future<List> getDelay(String po) {
//
//     final url =
//         "$baseUrl/ZSTOCK_DET_SRV_SRV/StockDetailSet"
//         "?\$filter=Ebeln eq '$po'"
//         "&\$format=json";
//
//     return _get(url);
//   }
//
//   /// 3️⃣ REJECTION DATA
//   Future<List> getRejection(String po) {
//
//     final url =
//         "$baseUrl/ZSTOCK_STK_SRV/ZQTYSet"
//         "?\$filter=Ebeln eq '$po'"
//         "&\$format=json";
//
//     return _get(url);
//   }
//
//   /// 4️⃣ VENDOR PERFORMANCE
//   Future<List> getVendorPerformance(String material) {
//
//     final url =
//         "$baseUrl/ZPO_LATE_TEST_SRV/VenPerformSet"
//         "?\$filter=Material eq '$material'"
//         "&\$format=json";
//
//     return _get(url);
//   }
// }

import 'dart:convert';
import 'package:http/http.dart' as http;

class SapOdataService {

  static const baseUrl =
      "https://192.168.10.33:44300/sap/opu/odata/SAP";

  static const username = "Msbcon_co";
  static const password = "Msbcon@bio20252025";

  static final auth =
      "Basic " + base64Encode(utf8.encode("$username:$password"));

  final headers = {
    "Authorization": auth,
    "Accept": "application/json"
  };

  Future<List> _get(String url) async {

    final res = await http.get(Uri.parse(url), headers: headers);

    print("STATUS: ${res.statusCode}");
    print("BODY: ${res.body}");

    if (res.statusCode != 200) return [];

    final json = jsonDecode(res.body);

    return json["d"]["results"] ?? [];
  }

  /// 1️⃣ MATERIAL DATA
  Future<List> getPoMaterials(String po) {

    final url =
        "$baseUrl/ZPO_TRACKER_SRV/PODetailSet"
        "?\$filter=Ebeln eq '$po'"
        "&\$format=json";

    return _get(url);
  }

  /// 2️⃣ DELAY DATA
  Future<List> getDelay(String po) {

    final url =
        "$baseUrl/ZSTOCK_DET_SRV_SRV/StockDetailSet"
        "?\$filter=Ebeln eq '$po'"
        "&\$format=json";

    return _get(url);
  }

  /// 3️⃣ REJECTION DATA
  Future<List> getRejection(String po) {

    final url =
        "$baseUrl/ZSTOCK_STK_SRV/ZQTYSet"
        "?\$filter=Ebeln eq '$po'"
        "&\$format=json";

    return _get(url);
  }

  /// 4️⃣ VENDOR PERFORMANCE
  Future<List> getVendorPerformance(String material) {

    final url =
        "$baseUrl/ZPO_LATE_TEST_SRV/VenPerformSet"
        "?\$filter=Material eq '$material'"
        "&\$format=json";

    return _get(url);
  }


  /// Generic GET (for new services like Express PO)
  Future<List> get(String path) async {

    final url = "$baseUrl$path";

    final res = await http.get(Uri.parse(url), headers: headers);

    print("STATUS: ${res.statusCode}");
    print("BODY: ${res.body}");

    if (res.statusCode != 200) return [];

    final json = jsonDecode(res.body);

    if (json["d"] != null && json["d"]["results"] != null) {
      return json["d"]["results"];
    }

    return [];
  }

  /// Generic POST (for Express PO creation)
  Future post(String path, Map body) async {

    final url = "$baseUrl$path";

    final res = await http.post(
      Uri.parse(url),
      headers: {
        ...headers,
        "Content-Type": "application/json"
      },
      body: jsonEncode(body),
    );

    print("POST STATUS: ${res.statusCode}");
    print("POST BODY: ${res.body}");

    if (res.statusCode == 200 || res.statusCode == 201) {
      return jsonDecode(res.body);
    }

    throw Exception("POST failed ${res.statusCode}");
  }
}