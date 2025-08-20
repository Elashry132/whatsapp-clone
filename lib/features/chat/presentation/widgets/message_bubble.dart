import 'package:flutter/material.dart';
import 'package:whatsapp_clone/features/chat/model/message_model.dart';

class MessageBubble extends StatelessWidget {
  final MessageModel message;
  final ThemeData theme;

  const MessageBubble({super.key, required this.message, required this.theme});

  @override
  Widget build(BuildContext context) {
    final isMe = message.type == "me";
    final colorScheme = theme.colorScheme;

    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        constraints: const BoxConstraints(maxWidth: 250),
        decoration: BoxDecoration(
          color: isMe
              ? colorScheme.secondary.withOpacity(0.2)
              : colorScheme.surface,
          borderRadius: BorderRadius.only(
            bottomLeft: const Radius.circular(10),
            bottomRight: const Radius.circular(10),
            topLeft: isMe ? const Radius.circular(10) : Radius.zero,
            topRight: isMe ? Radius.zero : const Radius.circular(10),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment:
              isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
          children: [
           
            Text(
              message.message,
              style: TextStyle(color: colorScheme.onSurface),
            ),
            const SizedBox(height: 4),
          
            Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  message.time,
                  style: TextStyle(
                    fontSize: 10,
                    color: colorScheme.onSurface.withOpacity(0.5),
                  ),
                ),
                if (isMe) ...[
                  const SizedBox(width: 4),
                  Icon(
                    Icons.check,
                    size: 12,
                    color: colorScheme.secondary,
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}
