
class CommandEngine {
  Function()? onOpenLatest;
  Function()? onNext;
  Function()? onPrevious;
  Function()? onApprove;
  Function()? onReject;
  Function()? onClose;

  /// 🔢 NEW: open by tile number (PO 1, PO 2...)
  Function(int index)? onOpenByIndex;
  // 👇 NEW: open by last 4 digits
  Function(String last4)? onOpenByLast4;

  //new amol changes
  Function(String query)? onSearch;
  Function()? onClearSearch;
  Function(int amount)? onAmountLessThan;
  Function(int amount)? onAmountGreaterThan;
  Function()? onResetFilter;
  //end new changes
  // 🔹 Analytics command
  Function(int index)? onAnalyticsByIndex;
  Function(String last4)? onAnalyticsByLast4;

  void process(String text) {
    final cmd = normalize(text);
    print("🎤 Heard in process normalization: $cmd");
    // 🔹 Navigation commands
    if (cmd.contains("latest")) {
      onOpenLatest?.call();
      return;
    }

    if (cmd.contains("next")) {
      onNext?.call();
      return;
    }

    if (cmd.contains("previous") || cmd.contains("back")) {
      onPrevious?.call();
      return;
    }

    if (cmd.contains("approve")) {
      onApprove?.call();
      return;
    }

    if (cmd.contains("reject")) {
      onReject?.call();
      return;
    }

    if (cmd.contains("close")) {
      onClose?.call();
      return;
    }
    /// 📊 ANALYTICS COMMAND
    if (cmd.contains("analytics")) {

      // analytics 4667
      final match4 = RegExp(r'\b\d{4}\b').firstMatch(cmd);
      if (match4 != null) {
        onAnalyticsByLast4?.call(match4.group(0)!);
        return;
      }

      // analytics 1
      final matchIndex = RegExp(r'\b\d+\b').firstMatch(cmd);
      if (matchIndex != null) {
        final index = int.parse(matchIndex.group(0)!) - 1;
        onAnalyticsByIndex?.call(index);
        return;
      }
    }
    // 🔍 SEARCH COMMAND
    final searchMatch = RegExp(r'search (po|purchase order)? ?(.+)').firstMatch(cmd);

    if (searchMatch != null) {
      final query = searchMatch.group(2)!.trim();
      onSearch?.call(query);
      return;
    }
    if (cmd.contains("clear search") || cmd.contains("reset search")) {
      onClearSearch?.call();
      return;
    }
    final lessMatch = RegExp(r'less than (\d+)').firstMatch(cmd);

    if (lessMatch != null) {
      final amount = int.parse(lessMatch.group(1)!);
      onAmountLessThan?.call(amount);
      return;
    }
    final greaterMatch = RegExp(r'(greater|more) than (\d+)').firstMatch(cmd);

    if (greaterMatch != null) {
      final amount = int.parse(greaterMatch.group(2)!);
      onAmountGreaterThan?.call(amount);
      return;
    }
    /// RESET FILTER
    if (cmd.contains("reset filter") ||
        cmd.contains("clear filter") ||
        cmd.contains("show all po") ||
        cmd.contains("show all purchase order")) {
      onResetFilter?.call();
      return;
    }
    // ✅ Detect 4 digit PO like: 4667
    final match4 = RegExp(r'\b\d{4}\b').firstMatch(cmd);
    if (match4 != null) {
      onOpenByLast4?.call(match4.group(0)!);
      return;
    }

    // Existing tile index logic (PO 1, PO 2...)
    // final matchIndex = RegExp(r'\b\d+\b').firstMatch(cmd);
    // if (matchIndex != null) {
    //   final index = int.parse(matchIndex.group(0)!) - 1;
    //   onOpenByIndex?.call(index);
    // }

    // 🔢 NUMBER COMMAND (PO 1, SHOW PO 2, OPEN 3)
    final match = RegExp(r'\b\d+\b').firstMatch(cmd);
    if (match != null) {
      final index = int.parse(match.group(0)!) - 1;
      onOpenByIndex?.call(index);
    }
  }

  /// 🧠 NORMALIZATION (VERY IMPORTANT)
  String normalize(String input) {
    var text = input.toLowerCase();

    // Fix common STT garbage
    final fixes = {
      "shopyo": "show po",
      "showpieyo": "show po",
      "showpiyo": "show po",
      "show your":"show po",
      "shop your":"show po",
      "show piyo":"show po",
      "shop po": "show po",
      "sophio": "show po",
      "shop you": "show po",
      "so pure": "show po",
      "shop Yovan":"show po",
      "purchase order": "po",
      "p o": "po",
      "pee o": "po",
      "number": "",
      "shop yo":"show po",
      "shop your":"show po",
      "so pure":"show po",
      "analytic": "analytics",
      "analysis": "analytics",
      "analytics screen": "analytics",
    };
    // Fix common STT mistakes
    // 🔊 Handle common STT mistakes for "show po"
    // text = text.replaceAll(RegExp(r'(shop|soap|so|show)\s*(you|pure|po)?'), 'show po');

    fixes.forEach((k, v) {
      text = text.replaceAll(k, v);
    });

    // Word → digit
    final words = {
      "zero": "0",
      "Yovan":"1",
      "one": "1",
      "won": "1",
      "two": "2",
      "to": "2",
      "too": "2",
      "three": "3",
      "four": "4",
      "for": "4",
      "five": "5",
      "six": "6",
      "seven": "7",
      "eight": "8",
      "nine": "9",
    };

    words.forEach((k, v) {
      text = text.replaceAll(RegExp(r'\b$k\b'), v);
    });

    // Join spaced digits
    text = text.replaceAll(RegExp(r'(\d)\s+(\d)'), r'$1$2');
    text = text.replaceAll(RegExp(r'\s+'), ' ').trim();

    return text;
  }
}
