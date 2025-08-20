class ChatModel {
  final String avatar;
  final String name;
  final String? message;
  final String time;
  final String date;
  final bool isTyping;
  final int countMessage;

  const ChatModel({
    required this.avatar,
    required this.name,
    this.message,
    required this.time,
    required this.date,
    required this.isTyping,
    required this.countMessage,
  });
}
