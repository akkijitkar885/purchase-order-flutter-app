import 'package:permission_handler/permission_handler.dart';
import 'dart:async';

class VoskService {
  late final dynamic _vosk;
  dynamic _recognizer;
  StreamSubscription<dynamic>? _resultSubscription;

  Function(String text)? onResult;

  Future<void> init() async {
    final status = await Permission.microphone.request();
    if (!status.isGranted) return;

    // _vosk = VoskFlutterPlugin.instance;
    await _vosk.init();

    final modelPath = await _vosk.copyAssets('assets/models/vosk');
    final model = await _vosk.createModel(modelPath);

    _recognizer = await _vosk.createRecognizer(
      model: model,
      sampleRate: 16000,
    );

    final stream = _recognizer?.onResult as Stream<dynamic>?;
    _resultSubscription = stream?.listen((dynamic text) {
      final t = (text ?? '').toString();
      if (t.trim().isNotEmpty) {
        print("🎤 Vosk heard: $t");
        onResult?.call(t.toLowerCase());
      }
    });
  }

  Future<void> start() async {
    try {
      await _recognizer?.start();
      print("🟢 Vosk started continuous listening");
    } catch (e) {
      print("Failed to start Vosk recognizer: $e");
    }
  }

  Future<void> stop() async {
    try {
      await _recognizer?.stop();
      await _resultSubscription?.cancel();
      print("🔴 Vosk stopped");
    } catch (e) {
      print("Failed to stop Vosk recognizer: $e");
    }
  }
}