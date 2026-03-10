import 'dart:convert';
import 'package:http/http.dart' as http;
import 'sap_odata_service.dart';

class ExpressPoService {

  final SapOdataService sap = SapOdataService();

  // Future markExpressPO(String po, String remark) async {
  //
  //   final url = Uri.parse(
  //     "${SapOdataService.baseUrl}/ZPO_EXPRESS_SRV/ExpressPOSet",
  //   );
  //
  //   final body = {
  //     "Ebeln": po,
  //     "ExpressFlag": "X",
  //     "Remark": remark
  //   };
  //
  //   final res = await http.post(
  //     url,
  //     headers: {
  //       "Authorization": SapOdataService.auth,
  //       "Content-Type": "application/json",
  //       "Accept": "application/json"
  //     },
  //     body: jsonEncode(body),
  //   );
  //
  //   print("POST STATUS: ${res.statusCode}");
  //   print("POST BODY: ${res.body}");
  //
  //   if (res.statusCode != 201 && res.statusCode != 200) {
  //     throw Exception("Express PO failed");
  //   }
  //
  //   return jsonDecode(res.body);
  // }

  Future markExpressPO(String po, String remark) async {

    final serviceUrl =
        "${SapOdataService.baseUrl}/ZPO_EXPRESS_SRV/ExpressPOSet";

    /// GET TOKEN
    final tokenResponse = await http.get(
      Uri.parse(serviceUrl),
      headers: {
        "Authorization": SapOdataService.auth,
        "x-csrf-token": "Fetch",
        "Accept": "application/json"
      },
    );

    final csrfToken = tokenResponse.headers["x-csrf-token"];

    final rawCookie = tokenResponse.headers["set-cookie"] ?? "";

    final sessionCookie = rawCookie
        .split(',')
        .firstWhere((c) => c.contains("SAP_SESSIONID"), orElse: () => "");

    print("CSRF TOKEN: $csrfToken");
    print("SESSION COOKIE: $sessionCookie");

    /// POST
    final res = await http.post(
      Uri.parse(serviceUrl),
      headers: {
        "Authorization": SapOdataService.auth,
        "Content-Type": "application/json",
        "Accept": "application/json",
        "x-csrf-token": csrfToken ?? "",
        "Cookie": sessionCookie
      },
      body: jsonEncode({
        "Ebeln": po,
        "ExpressFlag": "X",
        "Remark": remark
      }),
    );

    print("POST STATUS: ${res.statusCode}");
    print("POST BODY: ${res.body}");

    if (res.statusCode != 201 && res.statusCode != 200) {
      throw Exception("Express PO failed");
    }

    return jsonDecode(res.body);
  }


  // Future<List> getExpressPOs() async {
  //
  //   final url = Uri.parse(
  //     "${SapOdataService.baseUrl}/ZPO_EXPRESS_SRV/ExpressPOSet?\$format=json",
  //   );
  //
  //   final res = await http.get(
  //     url,
  //     headers: {
  //       "Authorization": SapOdataService.auth,
  //       "Accept": "application/json"
  //     },
  //   );
  //
  //   print("EXPRESS GET STATUS: ${res.statusCode}");
  //   print("EXPRESS GET BODY: ${res.body}");
  //
  //   if (res.statusCode != 200) return [];
  //
  //   final json = jsonDecode(res.body);
  //
  //   return json["d"]["results"] ?? [];
  // }
  Future<List> getExpressPOs() async {

    final url = Uri.parse(
      "${SapOdataService.baseUrl}/ZPO_EXPRESS_SRV/ExpressPOSet?\$format=json",
    );

    final res = await http.get(
      url,
      headers: {
        "Authorization": SapOdataService.auth,
        "Accept": "application/json"
      },
    );

    if (res.statusCode != 200) return [];

    final json = jsonDecode(res.body);

    return json["d"]["results"];
  }


}