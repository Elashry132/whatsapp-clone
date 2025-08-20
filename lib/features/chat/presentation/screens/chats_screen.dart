import 'package:flutter/material.dart';
import 'package:whatsapp_clone/features/chat/data/chat_dummy_data.dart';
import 'package:whatsapp_clone/features/chat/presentation/widgets/item_chat_widget.dart';


class ChatsScreen extends StatelessWidget {
  ChatsScreen({super.key});

  final DataDummy data = DataDummy();

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: data.chats.length,
      itemBuilder: (context, index) {
        return ItemChatWidget(
          data: data.chats[index],
        );
      },
    );
  }
}
