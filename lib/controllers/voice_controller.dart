import '../services/vosk_service.dart';
import '../services/command_engine.dart';

class VoiceController {
  final VoskService vosk = VoskService();
  final CommandEngine engine = CommandEngine();

  Future<void> init() async {
    await vosk.init();

    vosk.onResult = (text) {
      engine.process(text);
    };

    vosk.start(); // continuous always-on mic
  }
}
