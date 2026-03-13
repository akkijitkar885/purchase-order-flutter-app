// // import 'dart:ui';
// //
// // import '../services/command_engine.dart';
// // import '../services/voice_assistant.dart';
// //
// // class PoController {
// //   final VoiceAssistant voice = VoiceAssistant();
// //   final CommandEngine engine = CommandEngine();
// //
// //   bool pdfOpen = false;
// //
// //   VoidCallback? onOpenLatestUI;
// //   VoidCallback? onNextUI;
// //   VoidCallback? onPreviousUI;
// //   VoidCallback? onApproveUI;
// //   VoidCallback? onRejectUI;
// //   VoidCallback? onCloseUI;
// //
// //   Future<void> init() async {
// //     await voice.init();
// //
// //     voice.onCommand = (text) {
// //       engine.process(text);
// //     };
// //
// //     engine.onOpenLatest = () => onOpenLatestUI?.call();
// //     engine.onNext = () => onNextUI?.call();
// //     engine.onPrevious = () => onPreviousUI?.call();
// //     engine.onApprove = () => onApproveUI?.call();
// //     engine.onReject = () => onRejectUI?.call();
// //     engine.onClose = () => onCloseUI?.call();
// //   }
// //
// //   void startMic() => voice.listen();
// //
// //   void next() async {
// //     await loadPdf("next");
// //
// //     voice.speak(
// //       "Next PO opened",
// //       onComplete: () {
// //         Future.delayed(const Duration(milliseconds: 300), () {
// //           if (pdfOpen) voice.listen();
// //         });
// //       },
// //     );
// //   }
// //
// //   Future<void> loadPdf(String type) async {
// //     pdfOpen = true;
// //
// //     if (type == "latest") {
// //       print("Opening latest PO");
// //       // call your existing openLatestPO logic
// //     }
// //
// //     if (type == "next") {
// //       print("Opening next PO");
// //       // call your next PO logic here
// //     }
// //
// //     if (type == "previous") {
// //       print("Opening previous PO");
// //       // call your previous PO logic here
// //     }
// //   }
// //
// //
// //
// //   void speak(String text) {
// //     voice.speak(text, onComplete: () {
// //       if (pdfOpen) voice.listen();
// //     });
// //   }
// // }
//
//
// // import 'voice_assistant.dart';
// import '../models/po_model.dart';
// import '../services/voice_assistant.dart';
//
// class PoController {
//   final VoiceAssistant voice = VoiceAssistant();
//
//   /// Converts PO number like 45001234 → "one two three four"
//   String _spokenPoNumber(String poNumber) {
//     final lastFour = poNumber.substring(poNumber.length - 4);
//     final map = {
//       '0': 'zero',
//       '1': 'one',
//       '2': 'two',
//       '3': 'three',
//       '4': 'four',
//       '5': 'five',
//       '6': 'six',
//       '7': 'seven',
//       '8': 'eight',
//       '9': 'nine',
//     };
//
//     return lastFour.split('').map((d) => map[d]!).join(' ');
//   }
//
//   /// 🔊 SAME AS ANGULAR quickSpeak()
//   void speakPo(PoModel po) {
//     final speakNumber = _spokenPoNumber(po.purchaseOrder);
//
//     final text =
//         "Purchase Order ending with $speakNumber from ${po.vendorName}, "
//         "amount ${po.totalAmount} ${po.currency}, "
//         "created on ${po.createdDate}";
//
//     voice.speak(text);
//   }
//
//   void stopSpeaking() {
//     voice.stop();
//   }
// }

import 'dart:ui';
import '../services/voice_assistant.dart';
import '../services/command_engine.dart';

class PoController {
  final VoiceAssistant voice = VoiceAssistant();
  final CommandEngine engine = CommandEngine();
  Function(int index)? onOpenByIndexUI;


  bool pdfOpen = false;

  VoidCallback? onOpenLatestUI;
  VoidCallback? onNextUI;
  VoidCallback? onPreviousUI;
  VoidCallback? onApproveUI;
  VoidCallback? onRejectUI;
  VoidCallback? onCloseUI;

  Function(String status)? onSttStatus;
  Function(String last4)? onOpenByLast4UI;

  Function(String text)? onSearchUI;
  VoidCallback? onClearSearchUI;
  Function(int amount)? onAmountLessThanUI;
  Function(int amount)? onAmountGreaterThanUI;
  VoidCallback? onResetFilterUI;

  // 📊 Analytics callbacks
  Function(int index)? onAnalyticsByIndexUI;
  Function(String last4)? onAnalyticsByLast4UI;


  Future<void> init() async {
    await voice.init();
    engine.onOpenByLast4 = (last4) {
      onOpenByLast4UI?.call(last4);
    };


    engine.onOpenByIndex = (index) {
      onOpenByIndexUI?.call(index);
    };


    // 🔗 Voice → Command Engine
    // voice.onCommand = (text) {
    //   print("🎤 Heard raw: $text");
    //   engine.process(text);
    // };

    voice.onCommand = (text) {
      print("🎤 Heard raw: $text");

      // 🛑 STOP MIC immediately so command runs only once
      voice.stop();

      engine.process(text);
    };


    // 🔗 Command Engine → UI
    engine.onOpenLatest = () => onOpenLatestUI?.call();
    engine.onNext = () => onNextUI?.call();
    engine.onPrevious = () => onPreviousUI?.call();
    // engine.onApprove = () => onApproveUI?.call();
    // engine.onReject = () => onRejectUI?.call();
    engine.onApprove = () {
      if (pdfOpen) {
        onApproveUI?.call();
      } else {
        speak("Please open a purchase order first");
      }
    };

    engine.onReject = () {
      if (pdfOpen) {
        onRejectUI?.call();
      } else {
        speak("Please open a purchase order first");
      }
    };
    engine.onClose = () => onCloseUI?.call();

    engine.onSearch = (text) {
      onSearchUI?.call(text);
    };

    engine.onClearSearch = () {
      onClearSearchUI?.call();
    };

    engine.onAmountLessThan = (amount) {
      onAmountLessThanUI?.call(amount);
    };

    engine.onAmountGreaterThan = (amount) {
      onAmountGreaterThanUI?.call(amount);
    };
    engine.onResetFilter = () {
      onResetFilterUI?.call();
    };

    engine.onAnalyticsByIndex = (index) {
      onAnalyticsByIndexUI?.call(index);
    };

    engine.onAnalyticsByLast4 = (last4) {
      onAnalyticsByLast4UI?.call(last4);
    };

  }

  /// 🎤 MIC BUTTON (Angular Speak button equivalent)
  void startMic() {
    voice.startMic();
  }


  /// 🔊 SPEAK (Angular speakWithCallback equivalent)
  void speak(String text) {
    voice.speak(
      text,
      onComplete: () {
        if (pdfOpen) {
          Future.delayed(const Duration(milliseconds: 500), () {
            voice.startMic(); // 🔥 AUTO RESUME MIC
          });
        }
      },
    );
  }

  void stopSpeaking() {
    voice.stop();
  }
}
