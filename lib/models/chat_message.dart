// class ChatMessage {
//   final String chatId;
//   final String parentChatId;
//   final String ebeln;
//   final String userId;
//   final String message;
//   final DateTime createdAt;
//
//   ChatMessage({
//     required this.chatId,
//     required this.parentChatId,
//     required this.ebeln,
//     required this.userId,
//     required this.message,
//     required this.createdAt,
//   });
//
//   factory ChatMessage.fromJson(Map<String, dynamic> json) {
//     return ChatMessage(
//       chatId: json['ChatId'],
//       parentChatId: json['ParentChatId'] ?? '',
//       ebeln: json['Ebeln'],
//       userId: json['UserId'] ?? '',
//       message: json['Message'],
//       createdAt: DateTime.fromMillisecondsSinceEpoch(
//         int.parse(
//           json['CreatedAt']
//               .replaceAll("/Date(", "")
//               .replaceAll(")/", ""),
//         ),
//       ),
//     );
//   }
// }

class ChatMessage {
  final String chatId;
  final String parentChatId;
  final String userId;
  final String message;
  final DateTime createdAt;

  ChatMessage({
    required this.chatId,
    required this.parentChatId,
    required this.userId,
    required this.message,
    required this.createdAt,
  });

  factory ChatMessage.fromJson(Map<String, dynamic> json) {
    return ChatMessage(
      chatId: json['ChatId'] ?? '',
      parentChatId: json['ParentChatId'] ?? '',
      userId: json['UserId'] ?? '',
      message: json['Message'] ?? '',
      createdAt: _parseSapDate(json['CreatedAt']),
    );
  }

  static DateTime _parseSapDate(String sapDate) {
    final regex = RegExp(r'\d+');
    final match = regex.firstMatch(sapDate);
    final milliseconds = int.parse(match!.group(0)!);
    return DateTime.fromMillisecondsSinceEpoch(milliseconds);
  }
}