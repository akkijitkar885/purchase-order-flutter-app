// // // import 'dart:io';
// // // import 'package:face_verification/face_verification.dart';
// // // import 'package:flutter/material.dart';
// // // import 'screens/login_page.dart';
// // //
// // // class MyHttpOverrides extends HttpOverrides {
// // //   @override
// // //   HttpClient createHttpClient(SecurityContext? context) {
// // //     return super.createHttpClient(context)
// // //       ..badCertificateCallback = (cert, host, port) => true;
// // //   }
// // // }
// // //
// // // // Future<void> main() async {
// // // //   HttpOverrides.global = MyHttpOverrides();
// // // //   await FaceVerification.instance.init();
// // // //   runApp(const MyApp());
// // // // }
// // // Future<void> main() async {
// // //   WidgetsFlutterBinding.ensureInitialized(); // ✅ REQUIRED
// // //
// // //   HttpOverrides.global = MyHttpOverrides();
// // //
// // //   await FaceVerification.instance.init(); // now safe
// // //
// // //   runApp(const MyApp());
// // // }
// // //
// // //
// // // class MyApp extends StatelessWidget {
// // //   const MyApp({super.key});
// // //
// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return const MaterialApp(
// // //       debugShowCheckedModeBanner: false,
// // //       home: LoginPage(),
// // //     );
// // //   }
// // // }
// // import 'dart:io';
// // import 'package:face_verification/face_verification.dart';
// // import 'package:flutter/material.dart';
// // import 'screens/login_page.dart';
// // import 'widgets/theme_controller.dart'; // ✅ ADD THIS
// //
// // class MyHttpOverrides extends HttpOverrides {
// //   @override
// //   HttpClient createHttpClient(SecurityContext? context) {
// //     return super.createHttpClient(context)
// //       ..badCertificateCallback = (cert, host, port) => true;
// //   }
// // }
// //
// // Future<void> main() async {
// //   WidgetsFlutterBinding.ensureInitialized();
// //
// //   HttpOverrides.global = MyHttpOverrides();
// //
// //   await FaceVerification.instance.init();
// //
// //   runApp(const MyApp());
// // }
// //
// // class MyApp extends StatelessWidget {
// //   const MyApp({super.key});
// //
// //   @override
// //   Widget build(BuildContext context) {
// //
// //     return ValueListenableBuilder<ThemeMode>(
// //       valueListenable: ThemeController.themeNotifier, // 👈 listen to theme
// //       builder: (context, mode, child) {
// //
// //         return MaterialApp(
// //           debugShowCheckedModeBanner: false,
// //
// //           themeMode: mode, // 👈 dynamic theme switching
// //
// //           theme: ThemeData(
// //             brightness: Brightness.light,
// //             primarySwatch: Colors.blue,
// //           ),
// //
// //           darkTheme: ThemeData(
// //             brightness: Brightness.dark,
// //           ),
// //
// //           home: const LoginPage(),
// //         );
// //       },
// //     );
// //   }
// // }
// import 'dart:io';
// import 'package:face_verification/face_verification.dart';
// import 'package:flutter/material.dart';
// import 'screens/login_page.dart';
// import 'widgets/theme_controller.dart';
//
// class MyHttpOverrides extends HttpOverrides {
//   @override
//   HttpClient createHttpClient(SecurityContext? context) {
//     return super.createHttpClient(context)
//       ..badCertificateCallback = (cert, host, port) => true;
//   }
// }
//
// Future<void> main() async {
//
//   WidgetsFlutterBinding.ensureInitialized();
//
//   HttpOverrides.global = MyHttpOverrides();
//
//   await FaceVerification.instance.init();
//
//   runApp(const MyApp());
// }
//
// class MyApp extends StatelessWidget {
//
//   const MyApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//
//     return ValueListenableBuilder<ThemeMode>(
//       valueListenable: ThemeController.themeNotifier,
//
//       builder: (context, mode, child) {
//
//         return MaterialApp(
//           debugShowCheckedModeBanner: false,
//
//           themeMode: mode,
//
//           /// ✅ LIGHT THEME
//           theme: ThemeData(
//             brightness: Brightness.light,
//             useMaterial3: true,
//
//             primarySwatch: Colors.blue,
//
//             scaffoldBackgroundColor: Colors.white,
//
//             cardColor: Colors.white,
//
//             colorScheme: const ColorScheme.light(
//               surface: Colors.white,
//               surfaceTint: Colors.transparent, // ⭐ removes pink tint
//             ),
//           ),
//
//           /// ✅ DARK THEME
//           darkTheme: ThemeData(
//             brightness: Brightness.dark,
//             useMaterial3: true,
//
//             scaffoldBackgroundColor: const Color(0xFF121212),
//
//             cardColor: const Color(0xFF1E1E1E),
//
//             colorScheme: const ColorScheme.dark(
//               surface: Color(0xFF1E1E1E),
//               surfaceTint: Colors.transparent, // ⭐ removes purple tint
//             ),
//           ),
//
//           home: const LoginPage(),
//         );
//       },
//     );
//   }
// }
import 'dart:io';
import 'package:face_verification/face_verification.dart';
import 'package:flutter/material.dart';
import 'screens/login_page.dart';
import 'widgets/theme_controller.dart';

class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..badCertificateCallback = (cert, host, port) => true;
  }
}

Future<void> main() async {

  WidgetsFlutterBinding.ensureInitialized();

  HttpOverrides.global = MyHttpOverrides();

  await FaceVerification.instance.init();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {

  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    return ValueListenableBuilder<ThemeMode>(
      valueListenable: ThemeController.themeNotifier,

      builder: (context, mode, child) {

        return MaterialApp(
          debugShowCheckedModeBanner: false,

          themeMode: mode,

          /// 🌄 GLOBAL BACKGROUND IMAGE FOR WHOLE APP
          builder: (context, child) {
            return Stack(
              children: [
                Positioned.fill(
                  child: Image.asset(
                    "assets/images/background.png",
                    fit: BoxFit.cover,
                  ),
                ),
                child!,
              ],
            );
          },

          /// LIGHT THEME
          theme: ThemeData(
            brightness: Brightness.light,
            useMaterial3: true,

            primarySwatch: Colors.blue,

            scaffoldBackgroundColor: Colors.transparent,

            cardColor: Colors.white,

            colorScheme: const ColorScheme.light(
              surface: Colors.white,
              surfaceTint: Colors.transparent,
            ),
          ),

          /// DARK THEME
          darkTheme: ThemeData(
            brightness: Brightness.dark,
            useMaterial3: true,

            scaffoldBackgroundColor: Colors.transparent,

            cardColor: const Color(0xFF1E1E1E),

            colorScheme: const ColorScheme.dark(
              surface: Color(0xFF1E1E1E),
              surfaceTint: Colors.transparent,
            ),
          ),

          home: const LoginPage(),
        );
      },
    );
  }
}