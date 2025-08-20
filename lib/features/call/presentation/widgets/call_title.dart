import 'package:flutter/material.dart';

class CallTile extends StatelessWidget {
  final String name;
  final String avatar;
  final int countCalls;
  final bool answer;
  final String dateText;
  final ThemeData theme;

  const CallTile({
    super.key,
    required this.name,
    required this.avatar,
    required this.countCalls,
    required this.answer,
    required this.dateText,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) {
    final countText = countCalls >= 2 ? "($countCalls)" : "";

    return ListTile(
      leading: CircleAvatar(
        radius: 20.0,
        backgroundImage: NetworkImage(avatar),
      ),
      title: Text(
        name,
        style: TextStyle(
          color: theme.colorScheme.onSurface,
          fontWeight: FontWeight.w500,
        ),
      ),
      subtitle: Row(
        children: [
          Transform(
            alignment: Alignment.center,
            transform:
                answer ? Matrix4.rotationZ(-0.7) : Matrix4.rotationZ(2.3),
            child: Icon(
              Icons.arrow_forward,
              color: answer ? theme.colorScheme.secondary : Colors.red,
            ),
          ),
          const SizedBox(width: 4),
          Expanded(
            child: Text(
              "$countText $dateText",
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: theme.colorScheme.onSurface.withOpacity(0.6),
              ),
            ),
          ),
        ],
      ),
      trailing: IconButton(
        onPressed: () {},
        icon: Icon(
          Icons.call,
          size: 25.0,
          color: theme.colorScheme.secondary,
        ),
      ),
      onTap: () {},
    );
  }
}
