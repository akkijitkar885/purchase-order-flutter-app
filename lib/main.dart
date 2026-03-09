import 'dart:io';
import 'package:face_verification/face_verification.dart';
import 'package:flutter/material.dart';
import 'screens/login_page.dart';

class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..badCertificateCallback = (cert, host, port) => true;
  }
}

// Future<void> main() async {
//   HttpOverrides.global = MyHttpOverrides();
//   await FaceVerification.instance.init();
//   runApp(const MyApp());
// }
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized(); // ✅ REQUIRED

  HttpOverrides.global = MyHttpOverrides();

  await FaceVerification.instance.init(); // now safe

  runApp(const MyApp());
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoginPage(),
    );
  }
}
