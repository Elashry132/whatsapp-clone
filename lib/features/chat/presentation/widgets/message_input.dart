import 'package:flutter/material.dart';

class MessageInput extends StatelessWidget {
  final TextEditingController controller;
  final bool isTyping;
  final ValueChanged<String> onChanged;

  const MessageInput({
    super.key,
    required this.controller,
    required this.isTyping,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 7),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: controller,
              decoration: InputDecoration(
                filled: true,
                fillColor: colorScheme.surface,
                hintText: "Message",
                prefixIcon: Icon(
                  Icons.sentiment_satisfied_alt,
                  color: theme.iconTheme.color?.withOpacity(0.6),
                ),
                suffixIcon: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.attach_file_outlined,
                        color: theme.iconTheme.color?.withOpacity(0.6)),
                    const SizedBox(width: 16),
                    Icon(Icons.camera_alt_rounded,
                        color: theme.iconTheme.color?.withOpacity(0.6)),
                    const SizedBox(width: 16),
                  ],
                ),
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 0, vertical: 14),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
              ),
              onChanged: onChanged,
            ),
          ),
          const SizedBox(width: 8),
          GestureDetector(
            onTap: () {
              

              // TODO: Send message logic
              controller.clear();
            },
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: colorScheme.secondary,
                shape: BoxShape.circle,
              ),
              child: Icon(
                isTyping ? Icons.send : Icons.mic,
                size: 28,
                color: colorScheme.onSecondary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
