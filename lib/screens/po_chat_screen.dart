import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/chat_message.dart';
import '../services/chat_service.dart';

class PoChatScreen extends StatefulWidget {
  final String poNumber;
  final String userId;

  const PoChatScreen({
    Key? key,
    required this.poNumber,
    required this.userId,
  }) : super(key: key);

  @override
  State<PoChatScreen> createState() => _PoChatScreenState();
}

class _PoChatScreenState extends State<PoChatScreen> {

  final ChatService _service = ChatService();
  final TextEditingController _controller = TextEditingController();

  List<ChatMessage> messages = [];
  String? selectedReplyId;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadMessages();
  }

  // Future<void> loadMessages() async {
  //   final data = await _service.getMessages(widget.poNumber);
  //   setState(() {
  //     messages = data;
  //     isLoading = false;
  //   });
  // }
  Future<void> loadMessages() async {
    final data = await _service.getMessages(widget.poNumber);

    data.sort((a, b) => a.createdAt.compareTo(b.createdAt));

    setState(() {
      messages = data;
      isLoading = false;
    });
  }

  Map<String, List<ChatMessage>> groupMessages() {
    Map<String, List<ChatMessage>> grouped = {};

    for (var msg in messages) {
      if (msg.parentChatId.isEmpty) {
        grouped[msg.chatId] = [msg];
      }
    }

    for (var msg in messages) {
      if (msg.parentChatId.isNotEmpty) {
        grouped[msg.parentChatId]?.add(msg);
      }
    }

    return grouped;
  }

  Future<void> sendMessage() async {
    if (_controller.text.trim().isEmpty) return;

    if (selectedReplyId == null) {
      await _service.postMessage(
        poNumber: widget.poNumber,
        userId: widget.userId,
        message: _controller.text.trim(),
        msgType: "U",
      );
    } else {
      await _service.postReply(
        parentChatId: selectedReplyId!,
        poNumber: widget.poNumber,
        userId: widget.userId,
        message: _controller.text.trim(),
        msgType: "U",
      );
    }

    _controller.clear();
    selectedReplyId = null;
    await loadMessages();
  }

  Widget messageBubble(ChatMessage msg, bool isMe, {double indent = 0}) {
    return Padding(
      padding: EdgeInsets.only(left: indent),
      child: Align(
        alignment:
        isMe ? Alignment.centerRight : Alignment.centerLeft,
        child: Container(
          margin: const EdgeInsets.symmetric(vertical: 6),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: isMe ? Colors.blue : Colors.grey.shade200,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                msg.userId,
                style: TextStyle(
                  fontSize: 11,
                  color: isMe ? Colors.white70 : Colors.black54,
                ),
              ),
              const SizedBox(height: 4),

              //reply message parent
              // if (msg.parentChatId.isNotEmpty)
              //   Container(
              //     padding: const EdgeInsets.all(6),
              //     margin: const EdgeInsets.only(bottom: 4),
              //     decoration: BoxDecoration(
              //       color: Colors.black12,
              //       borderRadius: BorderRadius.circular(8),
              //     ),
              //     child: Text(
              //       "Replying to message",
              //       style: TextStyle(fontSize: 10),
              //     ),
              //   ),

              if (msg.parentChatId.isNotEmpty)
                Builder(
                  builder: (context) {
                    final parentMessage = messages.firstWhere(
                          (m) => m.chatId == msg.parentChatId,
                      orElse: () => msg,
                    );

                    return Container(
                      padding: const EdgeInsets.all(6),
                      margin: const EdgeInsets.only(bottom: 6),
                      decoration: BoxDecoration(
                        color: isMe ? Colors.white24 : Colors.black12,
                        borderRadius: BorderRadius.circular(8),
                        border: Border(
                          left: BorderSide(
                            color: isMe ? Colors.white70 : Colors.blue,
                            width: 3,
                          ),
                        ),
                      ),
                      child: Text(
                        parentMessage.message,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 11,
                          color: isMe ? Colors.white70 : Colors.black87,
                        ),
                      ),
                    );
                  },
                ),

              Text(
                msg.message,
                style: TextStyle(
                  color: isMe ? Colors.white : Colors.black87,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                DateFormat('hh:mm a').format(msg.createdAt),
                style: TextStyle(
                  fontSize: 10,
                  color: isMe ? Colors.white60 : Colors.black45,
                ),
              ),
              GestureDetector(
                onTap: () {
                  setState(() {
                    selectedReplyId = msg.chatId;
                  });
                },
                child: Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text(
                    "Reply",
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color:
                      isMe ? Colors.white70 : Colors.blue,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    final grouped = groupMessages();

    return Scaffold(
      appBar: AppBar(
        title: Text("PO ${widget.poNumber}"),
      ),
      body: Column(
        children: [

          // Expanded(
          //   child: isLoading
          //       ? const Center(child: CircularProgressIndicator())
          //       : ListView(
          //     padding: const EdgeInsets.all(10),
          //     children: grouped.entries.map((entry) {
          //       final mainMsg = entry.value.first;
          //       final replies = entry.value.skip(1);
          //
          //       return Column(
          //         crossAxisAlignment:
          //         CrossAxisAlignment.start,
          //         children: [
          //           messageBubble(
          //               mainMsg,
          //               mainMsg.userId ==
          //                   widget.userId),
          //
          //           ...replies.map((reply) =>
          //               messageBubble(
          //                   reply,
          //                   reply.userId ==
          //                       widget.userId,
          //                   indent: 30)),
          //         ],
          //       );
          //     }).toList(),
          //   ),
          // ),

          Expanded(
            child: isLoading
                ? const Center(child: CircularProgressIndicator())
                : ListView.builder(
              padding: const EdgeInsets.all(10),
              itemCount: messages.length,
              itemBuilder: (context, index) {
                final msg = messages[index];

                return messageBubble(
                  msg,
                  msg.userId == widget.userId,
                );
              },
            ),
          ),

          if (selectedReplyId != null)
            Container(
              padding: const EdgeInsets.all(8),
              color: Colors.grey.shade200,
              child: Row(
                children: [
                  const Expanded(child: Text("Replying...")),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () {
                      setState(() {
                        selectedReplyId = null;
                      });
                    },
                  )
                ],
              ),
            ),

          Container(
            padding: const EdgeInsets.symmetric(
                horizontal: 10, vertical: 6),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: InputDecoration(
                      hintText: "Type message...",
                      border: OutlineInputBorder(
                        borderRadius:
                        BorderRadius.circular(20),
                      ),
                      contentPadding:
                      const EdgeInsets.symmetric(
                          horizontal: 16),
                    ),
                  ),
                ),
                const SizedBox(width: 6),
                CircleAvatar(
                  backgroundColor: Colors.blue,
                  child: IconButton(
                    icon: const Icon(Icons.send,
                        color: Colors.white),
                    onPressed: sendMessage,
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}