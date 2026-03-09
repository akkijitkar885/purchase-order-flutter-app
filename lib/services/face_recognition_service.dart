import 'package:google_mlkit_face_detection/google_mlkit_face_detection.dart';

class FaceRecognitionService {
  static List<double> faceToVector(Face face) {
    final vector = <double>[];

    // Use bounding box normalization
    final rect = face.boundingBox;
    final w = rect.width;
    final h = rect.height;

    for (final landmark in face.landmarks.values) {
      if (landmark != null) {
        final nx = (landmark.position.x - rect.left) / w;
        final ny = (landmark.position.y - rect.top) / h;
        vector.add(nx);
        vector.add(ny);
      }
    }

    return vector;
  }

  static double euclideanDistance(List<double> a, List<double> b) {
    double sum = 0;
    final len = a.length < b.length ? a.length : b.length;

    for (int i = 0; i < len; i++) {
      sum += (a[i] - b[i]) * (a[i] - b[i]);
    }
    return sum;
  }

  static bool isMatch(List<double> v1, List<double> v2) {
    final distance = euclideanDistance(v1, v2);

    // Try thresholds between 0.02 and 0.15
    print("Distance: $distance");

    return distance < 0.08;
  }
}
