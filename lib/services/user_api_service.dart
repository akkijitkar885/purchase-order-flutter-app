import 'dart:convert';
import 'dart:io';
import 'package:http/io_client.dart';

class UserApiService {
  final String baseUrl =
      "https://192.168.10.33:44300/sap/opu/odata/sap/ZUSER_AUTH_PROJ_SRV/UserSet";

  final String auth =
      "Basic " + base64Encode(utf8.encode("Msbcon_co:Msbcon@bio20252025"));

  String? csrfToken;
  String? cookie;

  IOClient get client =>
      IOClient(HttpClient()..badCertificateCallback = (_, __, ___) => true);

  // -------------------------------
  // STEP 1: FETCH CSRF TOKEN
  // -------------------------------


  Future<void> fetchCsrfToken() async {
    final res = await client.get(
      Uri.parse(baseUrl),
      headers: {
        "Authorization": auth,
        "X-CSRF-Token": "Fetch",
        "Accept": "application/json",
      },
    );

    csrfToken = res.headers['x-csrf-token'];

    final rawSetCookie = res.headers['set-cookie'];

    if (rawSetCookie != null) {
      // Split multiple cookies and keep only name=value
      final cookies = rawSetCookie.split(',');

      final cookiePairs = cookies.map((c) {
        return c.split(';').first.trim();
      }).toList();

      cookie = cookiePairs.join('; ');
    }

    if (csrfToken == null || cookie == null) {
      throw Exception("Failed to fetch CSRF or cookies");
    }

    print("CSRF: $csrfToken");
    print("COOKIE SENT BACK: $cookie");
  }


  // -------------------------------
  // STEP 2: CREATE USER (POST)
  // -------------------------------

  Future<void> createUser({
    required String username,
    required String password,
    required String role,
    required String clientCode,
    required String profileImageBase64,
  }) async {
    if (csrfToken == null || cookie == null) {
      await fetchCsrfToken();
    }

    final body = {
      "Username": username,
      "Password": password,
      "UserRole": role,
      "Client": clientCode,
      "ProfileImage": profileImageBase64,
    };

    final res = await client.post(
      Uri.parse(baseUrl),
      headers: {
        "Authorization": auth,
        "Content-Type": "application/json",
        "Accept": "application/json",
        "X-CSRF-Token": csrfToken!,
        "Cookie": cookie!,
      },
      body: jsonEncode(body),
    );

    if (res.statusCode != 201 && res.statusCode != 200) {
      throw Exception(res.body);
    }
  }


  Future<List<Map<String, dynamic>>> getUsers() async {
    final clientHttp = IOClient(
      HttpClient()..badCertificateCallback = (_, __, ___) => true,
    );

    final url = Uri.parse(
      "https://192.168.10.33:44300/sap/opu/odata/sap/ZUSER_AUTH_PROJ_SRV/UserSet?\$format=json",
    );

    final response = await clientHttp.get(
      url,
      headers: {
        "Authorization": "Basic "+ base64Encode(utf8.encode("Msbcon_co:Msbcon@bio20252025")),
        "Accept": "application/json",
      },
    );

    if (response.statusCode == 200) {
      final decoded = jsonDecode(response.body);

      // SAP OData standard structure
      final List results = decoded["d"]["results"];

      return results.cast<Map<String, dynamic>>();
    } else {
      throw Exception("Failed to load users: ${response.body}");
    }
  }
}
