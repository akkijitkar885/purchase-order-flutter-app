import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/chat_message.dart';

class ChatService {
  String? _csrfToken;
  String? _cookies;
  // 🔹 Base URL (only host)
  static const String baseUrl =
      "https://192.168.10.33:44300";

  // 🔹 SAP Service Path
  static const String servicePath =
      "/sap/opu/odata/sap/Z_CHATBOT_PO_SRV";

  // 🔹 Credentials (DEV only)
  static const String username = "MSBCON_CO";
  static const String password = "Msbcon@bio20252025";

  String get basicAuth {
    final creds = base64Encode(utf8.encode('$username:$password'));
    return 'Basic $creds';
  }

  // Future<List<ChatMessage>> getMessages(String poNumber) async {
  //   print("📦 po numberrrrrr: ${poNumber}");
  //   final url =
  //       "$baseUrl$servicePath/POHeaderSet"
  //       "?\$format=json"
  //       "&\$filter=Ebeln eq '$poNumber'"
  //       "&sap-client=110";
  //
  //   final response = await http.get(
  //     Uri.parse(url),
  //     headers: {
  //       "Authorization": basicAuth,
  //       "Content-Type": "application/json",
  //     },
  //   );
  //   print("✅ Status Code: ${response.statusCode}");
  //   print("📦 Raw Body: ${response.body}");
  //
  //   if (response.statusCode == 200) {
  //
  //     final data = jsonDecode(response.body);
  //     final results = data['d']['results'] as List;
  //     print("📦 resultttttt bodyy: ${data}");
  //     print("📦 resultttttt: ${results}");
  //     return results
  //         .map((e) => ChatMessage.fromJson(e))
  //         .toList();
  //
  //   } else {
  //     throw Exception(
  //         "SAP Error: ${response.statusCode} - ${response.body}");
  //   }
  // }


  Future<List<ChatMessage>> getMessages(String poNumber) async {
    print("📦 PO: $poNumber");

    final url =
        "$baseUrl$servicePath/POHeaderSet"
        "?\$format=json"
        "&\$filter=Ebeln eq '$poNumber'"
        "&sap-client=110";

    final response = await http.get(
      Uri.parse(url),
      headers: {
        "Authorization": basicAuth,
        "X-CSRF-Token": "Fetch", // 🔥 IMPORTANT
      },
    );

    print("✅ Status: ${response.statusCode}");

    if (response.statusCode == 200) {

      // ✅ Store CSRF token
      _csrfToken = response.headers['x-csrf-token'];

      // ✅ Store cookies
      // _cookies = response.headers['set-cookie'];
      final rawCookie = response.headers['set-cookie'];

      if (rawCookie != null) {
        final cookies = rawCookie.split(',');

        String sessionCookie = '';
        String userContextCookie = '';

        for (var cookie in cookies) {
          if (cookie.contains('SAP_SESSIONID')) {
            sessionCookie = cookie.split(';')[0];
          }
          if (cookie.contains('sap-usercontext')) {
            userContextCookie = cookie.split(';')[0];
          }
        }

        _cookies = "$sessionCookie; $userContextCookie";
      }

      print("🔐 CSRF Token: $_csrfToken");
      print("🍪 Cookies: $_cookies");

      final data = jsonDecode(response.body);
      final results = data['d']['results'] as List;

      return results.map((e) => ChatMessage.fromJson(e)).toList();

    } else {
      throw Exception("SAP Error ${response.statusCode}");
    }
  }


  // Future<void> postMessage({required String poNumber, required String userId, required String message,}) async {
  //   await http.post(
  //     Uri.parse("https://your-ip/.../POHeaderSet"),
  //     headers: {
  //       "Content-Type": "application/json",
  //       "Authorization": "Basic XXXXX",
  //     },
  //     body: jsonEncode({
  //       "Ebeln": poNumber,
  //       "UserId": userId,
  //       "Message": message,
  //       "MsgType": "U"
  //     }),
  //   );
  // }

  Future<void> postMessage({
    required String poNumber,
    required String userId,
    required String message,
    required String msgType,
  }) async {

    if (_csrfToken == null || _cookies == null) {
      throw Exception("CSRF token not fetched. Call getMessages first.");
    }

    final url =
        "$baseUrl$servicePath/POHeaderSet?sap-client=110";

    final body = jsonEncode({
      "Ebeln": poNumber,
      "UserId": userId,
      "Message": message,
      "MsgType": "U",
    });
    print("🍪 bodyyyyyyyyyyy: $body");
    final response = await http.post(
      Uri.parse(url),
      headers: {
        "Authorization": basicAuth,
        "Content-Type": "application/json",
        "X-CSRF-Token": _csrfToken!,
        "Cookie": _cookies!, // 🔥 VERY IMPORTANT
      },
      body: body,
    );

    print("📤 POST Status: ${response.statusCode}");
    print("📤 POST Body: ${response.body}");

    if (response.statusCode != 201 && response.statusCode != 200) {
      throw Exception("POST Failed ${response.statusCode}");
    }
  }

  // Future<void> postReply({
  //   required String parentChatId,
  //   required String poNumber,
  //   required String userId,
  //   required String message,
  // }) async {
  //   await http.post(
  //     Uri.parse("https://your-ip/.../POHeaderSet"),
  //     headers: {
  //       "Content-Type": "application/json",
  //       "Authorization": "Basic XXXXX",
  //     },
  //     body: jsonEncode({
  //       "ParentChatId": parentChatId,
  //       "Ebeln": poNumber,
  //       "UserId": userId,
  //       "Message": message,
  //       "MsgType": "U"
  //     }),
  //   );
  // }


  Future<void> postReply({
    required String parentChatId,
    required String poNumber,
    required String userId,
    required String message,
    required String msgType,
  }) async {

    if (_csrfToken == null || _cookies == null) {
      throw Exception("CSRF token not fetched. Call getMessages first.");
    }

    final url =
        "$baseUrl$servicePath/POHeaderSet?sap-client=110";

    final body = jsonEncode({
      "ParentChatId": parentChatId,
      "Ebeln": poNumber,
      "UserId": userId,
      "Message": message,
      "MsgType": msgType,
    });

    print("🍪 Sending Cookies: $_cookies");
    print("🔐 Sending CSRF: $_csrfToken");
    print("📤 Reply Body: $body");

    final response = await http.post(
      Uri.parse(url),
      headers: {
        "Authorization": basicAuth,
        "Content-Type": "application/json",
        "X-CSRF-Token": _csrfToken!,
        "Cookie": _cookies!,
      },
      body: body,
    );

    print("📤 Reply Status: ${response.statusCode}");
    print("📤 Reply Response: ${response.body}");

    if (response.statusCode != 201 && response.statusCode != 200) {
      throw Exception("Reply Failed ${response.statusCode}");
    }
  }
}