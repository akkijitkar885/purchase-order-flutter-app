import 'dart:async';
import 'dart:ui';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:speech_to_text/speech_to_text.dart';


class VoiceAssistant {
  final FlutterTts _tts = FlutterTts();
  SpeechToText _stt = SpeechToText();

  bool isSpeaking = false;
  bool isListening = false;
  bool _commandModeActive = false;
  Timer? _keepAliveTimer;

  String _lastSpokenText = "";
  DateTime _lastTtsTime = DateTime.fromMillisecondsSinceEpoch(0);

  Function(String text)? onCommand;

  // ===============================
  // INIT
  // ===============================
  Future<void> init() async {
    await _tts.setLanguage("en-IN");
    await _tts.setSpeechRate(0.5);

    await _stt.initialize(
      onStatus: (status) {
        print("STT status: $status");

        // 🔥 Android auto-stop recovery
        if (status == "done" && _commandModeActive && !isSpeaking) {
          _restartListening();
        }
      },
      onError: (error) {
        print("STT error: ${error.errorMsg}");

        isListening = false;

        if (_commandModeActive) {
          _restartListening();
        }
      },
    );
  }

  // ===============================
  // 🔊 SPEAK (MIC HARD PAUSE)
  // ===============================
  Future<void> speak(String text, {VoidCallback? onComplete}) async {
    if (text.isEmpty) return;

    await _stt.stop();
    isListening = false;
    isSpeaking = true;

    _lastSpokenText = text.toLowerCase();
    _lastTtsTime = DateTime.now();

    await _tts.speak(text);

    _tts.setCompletionHandler(() {
      isSpeaking = false;
      onComplete?.call();

      if (_commandModeActive) {
        Future.delayed(const Duration(milliseconds: 900), () {
          _startListening();
        });
      }
    });
  }

  // ===============================
  // 🎤 MIC BUTTON
  // ===============================
  // Future<void> startMic() async {
  //   if (_commandModeActive) return;
  //
  //   _commandModeActive = true;
  //   _startListening();
  // }
  // Future<void> startMic() async {
  //   print("🎤 Speak button pressed");
  //
  //   // Always reset session
  //   await _stt.stop();
  //   await Future.delayed(const Duration(milliseconds: 200));
  //
  //   // Enable command mode
  //   _commandModeActive = true;
  //
  //   // Start listening fresh
  //   _startListening();
  // }

  // Future<void> startMic() async {
  //   print("🎤 Speak button pressed");
  //
  //   await _stt.stop();
  //   await Future.delayed(const Duration(milliseconds: 200));
  //
  //   _commandModeActive = true;
  //
  //   _startListening();
  //
  //   // 🔥 Keep alive watchdog
  //   _keepAliveTimer?.cancel();
  //   _keepAliveTimer = Timer.periodic(const Duration(seconds: 10), (_) {
  //     if (!_commandModeActive) return;
  //
  //     if (!isListening && !isSpeaking) {
  //       print("♻️ Watchdog restarting mic");
  //       _startListening();
  //     }
  //   });
  // }

  Future<void> startMic() async {
    print("🎤 Speak button pressed");

    // Always reset cleanly
    await _stt.stop();
    await Future.delayed(const Duration(milliseconds: 150));

    _commandModeActive = true;

    // Force reset flags
    isListening = false;
    isSpeaking = false;

    // Start listening
    _startListening();
  }


  // ===============================
  // 🎧 LISTEN CORE
  // ===============================
  Future<void> _startListening() async {
    if (!_commandModeActive) return;
    if (!_stt.isAvailable) return;
    if (isListening || isSpeaking) return;

    isListening = true;

    await _stt.listen(
      localeId: "en_IN",

      listenFor: const Duration(seconds: 30), // max session
      pauseFor: const Duration(seconds: 5),   // silence before auto-stop

      partialResults: false,
      cancelOnError: false,

      onResult: (result) async {
        if (!result.finalResult) return;

        isListening = false;
        final text = result.recognizedWords.toLowerCase();
        // debugPrint("🎤 Heard: $text");

        // 🚫 Ignore TTS echo (within 1.2s)
        final diff =
            DateTime.now().difference(_lastTtsTime).inMilliseconds;

        if (diff < 1200 && text.contains(_lastSpokenText)) {
          _restartListening();
          return;
        }

        onCommand?.call(text);

        // 🛑 Stop ONLY on "close"
        if (text.contains("Stop")) {
          await stopCommandMode();
          return;
        }

        _restartListening();
      },
    );

  }

  void _restartListening() {
    if (!_commandModeActive) return;
    if (isSpeaking || isListening) return;

    Future.delayed(const Duration(milliseconds: 600), () {
      _startListening();
    });
  }


  // ===============================
  // 🛑 STOP VOICE MODE
  // ===============================
  // Future<void> stopCommandMode() async {
  //   _commandModeActive = false;
  //
  //   await _stt.stop();
  //   isListening = false;
  //
  //   print("🛑 Command mode stopped");
  // }

  // Future<void> stopCommandMode() async {
  //   _commandModeActive = false;
  //
  //   await _stt.stop();
  //   isListening = false;
  //
  //   print("🛑 Command mode stopped");
  // }

  // Future<void> stopCommandMode() async {
  //   _commandModeActive = false;
  //   _keepAliveTimer?.cancel();
  //
  //   await _stt.stop();
  //   isListening = false;
  //
  //   print("🛑 Command mode stopped");
  // }
  Future<void> stopCommandMode() async {
    _commandModeActive = false;

    await _stt.stop();

    isListening = false;
    isSpeaking = false;

    print("🛑 Command mode stopped");
  }


  // ===============================
  // ⛔ FULL STOP
  // ===============================
  // Future<void> stop() async {
  //   _commandModeActive = false;
  //
  //   await _tts.stop();
  //   await _stt.stop();
  //
  //   isListening = false;
  //   isSpeaking = false;
  // }

  Future<void> stop() async {
    _commandModeActive = false;
    _keepAliveTimer?.cancel();

    await _tts.stop();
    await _stt.stop();

    isListening = false;
    isSpeaking = false;
  }
}
