class ChatMessageModel {
  final String sender;
  final String message;
  final String time;
  final bool isMe;

  ChatMessageModel({
    required this.sender,
    required this.message,
    required this.time,
    required this.isMe,
  });
}
