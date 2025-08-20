import 'package:flutter/material.dart';

class ChatAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String name;
  final String image;
  final ThemeData theme;

  const ChatAppBar({
    super.key,
    required this.name,
    required this.image,
    required this.theme,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      leadingWidth: 20,
      title: Row(
        children: [
          CircleAvatar(
            backgroundColor: theme.colorScheme.surface.withOpacity(0.5),
            backgroundImage: NetworkImage(image),
          ),
          const SizedBox(width: 7),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(fontSize: 16)),
                Text(
                  "Last seen today 19:00 pm",
                  style: TextStyle(
                    fontSize: 14,
                    color: theme.colorScheme.onSurface.withOpacity(0.7),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      actions: const [
        Icon(Icons.video_call),
        SizedBox(width: 12),
        Icon(Icons.phone),
        SizedBox(width: 12),
        Icon(Icons.more_vert),
      ],
    );
  }
}
