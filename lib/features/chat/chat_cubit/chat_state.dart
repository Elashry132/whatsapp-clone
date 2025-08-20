import 'package:whatsapp_clone/features/chat/model/message_model.dart';

abstract class ChatState {
  final List<MessageModel> messages;
  final bool isTyping;

  ChatState({required this.messages, this.isTyping = false});
}

class ChatInitial extends ChatState {
  ChatInitial() : super(messages: []);
}

class ChatLoaded extends ChatState {
  ChatLoaded({required List<MessageModel> messages, bool isTyping = false})
      : super(messages: messages, isTyping: isTyping);
}