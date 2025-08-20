import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:whatsapp_clone/features/chat/chat_cubit/chat_state.dart';
import 'package:whatsapp_clone/features/chat/data/chat_dummy_data.dart';
import 'package:whatsapp_clone/features/chat/model/message_model.dart';

class ChatCubit extends Cubit<ChatState> {
  final String chatName;
  final DataDummy data;

  ChatCubit({required this.chatName, required this.data})
      : super(ChatInitial());

  void loadMessages() {
    final rawMessages = data.personMessages[chatName] ?? [];
   
    final messages = rawMessages.map<MessageModel>((m) {
      return MessageModel(
        message: m.message,
        type: "other", 
        time:
            "${DateTime.now().hour.toString().padLeft(2, '0')}:${DateTime.now().minute.toString().padLeft(2, '0')}",
      );
    }).toList();

    emit(ChatLoaded(messages: messages));
  }

  void sendMessage(String text) {
    if (text.isEmpty) return;

    final newMessage = MessageModel(
      message: text,
      type: "me",
      time:
          "${DateTime.now().hour.toString().padLeft(2, '0')}:${DateTime.now().minute.toString().padLeft(2, '0')}",
    );

    final updatedMessages = List<MessageModel>.from(state.messages)
      ..add(newMessage);
    emit(ChatLoaded(messages: updatedMessages, isTyping: false));
  }

  void setTyping(bool typing) {
    emit(ChatLoaded(messages: state.messages, isTyping: typing));
  }
}
