// import 'dart:convert';
// import 'dart:io';
// import 'package:face_verification/face_verification.dart';
// import 'package:path_provider/path_provider.dart';
//
// // class FaceEngineService {
// //   static bool initialized = false;
// //
// //   static Future<void> init() async {
// //     if (initialized) return;
// //     await FaceVerification.instance.init();
// //     initialized = true;
// //   }
// //
// //   /// Convert base64 → temp image file
// //   static Future<File> base64ToFile(String base64) async {
// //     final bytes = base64Decode(base64);
// //     final dir = await getTemporaryDirectory();
// //     final file = File('${dir.path}/${DateTime.now().millisecondsSinceEpoch}.jpg');
// //     await file.writeAsBytes(bytes);
// //     return file;
// //   }
// //
// //   /// Register all SAP users into FaceNet
// //   static Future<void> registerAllUsers(List users) async {
// //
// //     await FaceVerification.instance.clearAll();
// //
// //     for (final user in users) {
// //       final id = user["Username"];
// //       final base64 = user["ProfileImage"];
// //
// //       if (id == null || base64 == null || base64.isEmpty) continue;
// //
// //       final file = await base64ToFile(base64);
// //
// //       await FaceVerification.instance.registerFromImagePath(
// //         id: id,
// //         imagePath: file.path,
// //         imageId: "sap_profile",
// //       );
// //     }
// //   }
// //
// //   /// Verify live captured image
// //   static Future<String?> verifyFace(String imagePath) async {
// //     return await FaceVerification.instance.verifyFromImagePath(
// //       imagePath: imagePath,
// //       threshold: 0.60,
// //     );
// //   }
// // }
//
// class FaceEngineService {
//   static bool initialized = false;
//   static bool registered = false;
//
//   static Future<void> init() async {
//     if (initialized) return;
//     await FaceVerification.instance.init();
//     initialized = true;
//     print("✅ Face engine initialized");
//   }
//
//   static Future<File> base64ToFile(String base64) async {
//     final bytes = base64Decode(base64);
//     final dir = await getTemporaryDirectory();
//     final file = File('${dir.path}/${DateTime.now().millisecondsSinceEpoch}.jpg');
//     await file.writeAsBytes(bytes);
//     return file;
//   }
//
//   // static Future<void> registerAllUsers(List users) async {
//   //   if (registered) return; // 🔥 IMPORTANT
//   //
//   //   print("🧹 Clearing old faces");
//   //   await FaceVerification.instance.clearAll();
//   //
//   //   int count = 0;
//   //
//   //   for (final user in users) {
//   //     final id = user["Username"];
//   //     final base64 = user["ProfileImage"];
//   //
//   //     if (id == null || base64 == null || base64.isEmpty) continue;
//   //
//   //     final file = await base64ToFile(base64);
//   //
//   //     await FaceVerification.instance.registerFromImagePath(
//   //       id: id,
//   //       imagePath: file.path,
//   //       imageId: "sap_profile",
//   //     );
//   //
//   //     print("✅ Registered: $id");
//   //     count++;
//   //   }
//   //
//   //   registered = true;
//   //   print("🎯 Total faces registered: $count");
//   // }
//
//   static Future<void> registerAllUsers(List users) async {
//     if (!initialized) await init();
//
//     // Clear only once at beginning
//     await FaceVerification.instance.clearAll();
//
//     int count = 0;
//
//     for (final user in users) {
//       final id = user["Username"];
//       final base64 = user["ProfileImage"];
//
//       if (id == null || base64 == null || base64.isEmpty) continue;
//
//       final file = await base64ToFile(base64);
//
//       await FaceVerification.instance.registerFromImagePath(
//         id: id,
//         imagePath: file.path,
//         imageId: "${id}_profile",
//
//       );
//
//       count++;
//       print("✅ Registered: $id");
//     }
//
//     print("🧠 Total registered faces: $count");
//   }
//
//
//   static Future<String?> verifyFace(String imagePath) async {
//     final result = await FaceVerification.instance.verifyFromImagePath(
//       imagePath: imagePath,
//       threshold: 0.60, // more realistic
//     );
//
//     print("🧠 Verify result: $result");
//     return result;
//   }
// }
//
import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'package:face_verification/face_verification.dart';
import 'package:path_provider/path_provider.dart';

class FaceEngineService {
  static bool initialized = false;

  // Store embeddings locally
  static final Map<String, List<double>> _embeddings = {};

  static Future<void> init() async {
    if (initialized) return;
    await FaceVerification.instance.init();
    initialized = true;
  }

  /// Convert base64 → temp file
  static Future<File> base64ToFile(String base64) async {
    final bytes = base64Decode(base64);
    final dir = await getTemporaryDirectory();
    final file = File('${dir.path}/${DateTime.now().millisecondsSinceEpoch}.jpg');
    await file.writeAsBytes(bytes);
    return file;
  }

  /// Register all users and store embeddings locally
  // static Future<void> registerAllUsers(List users) async {
  //   _embeddings.clear();
  //
  //   for (final user in users) {
  //     final id = user["Username"];
  //     final base64 = user["ProfileImage"];
  //
  //     if (id == null || base64 == null || base64.isEmpty) continue;
  //
  //     final file = await base64ToFile(base64);
  //
  //     // Extract embedding instead of register
  //     final embedding = await FaceVerification.instance.getEmbeddingFromImagePath(
  //       imagePath: file.path,
  //     );
  //
  //     if (embedding != null) {
  //       _embeddings[id] = embedding;
  //       print("✅ Registered embedding for $id");
  //     }
  //   }
  //
  //   print("🧠 Total embeddings stored: ${_embeddings.length}");
  // }
  static Future<void> registerAllUsers(List users) async {

    // CLEAR ONLY ONCE
    // await FaceVerification.instance.clearAll();

    for (final user in users) {
      final id = user["Username"];
      final base64 = user["ProfileImage"];

      if (id == null || base64 == null || base64.isEmpty) continue;

      final file = await base64ToFile(base64);

      await FaceVerification.instance.registerFromImagePath(
        id: id,
        imagePath: file.path,
        imageId: id, // make imageId unique per user
      );

      print("✅ Registered: $id");
    }

    print("🧠 Total users registered: ${users.length}");
  }


  /// Verify face by comparing manually
  // static Future<String?> verifyFace(String imagePath) async {
  //   final probeEmbedding = await FaceVerification.instance.getEmbeddingFromImagePath(
  //     imagePath: imagePath,
  //   );
  //
  //   if (probeEmbedding == null) return null;
  //
  //   String? bestId;
  //   double bestScore = double.infinity;
  //
  //   for (final entry in _embeddings.entries) {
  //     final distance = _euclideanDistance(probeEmbedding, entry.value);
  //
  //     print("🔍 Compare with ${entry.key} → $distance");
  //
  //     if (distance < bestScore) {
  //       bestScore = distance;
  //       bestId = entry.key;
  //     }
  //   }
  //
  //   print("🏆 Best match: $bestId ($bestScore)");
  //
  //   // Threshold (tune if needed)
  //   if (bestScore < 1.0) {
  //     return bestId;
  //   }
  //
  //   return null;
  // }
  static Future<String?> verifyFace(String imagePath) async {
    final result = await FaceVerification.instance.verifyFromImagePath(
      imagePath: imagePath,
      threshold: 0.60,
    );

    print("🧠 Verify result: $result");
    return result;
  }

  static double _euclideanDistance(List<double> a, List<double> b) {
    double sum = 0;
    for (int i = 0; i < a.length; i++) {
      sum += pow(a[i] - b[i], 2);
    }
    return sqrt(sum);
  }
}
