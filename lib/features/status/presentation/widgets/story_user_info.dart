import 'package:flutter/material.dart';

class StoryUserInfo extends StatelessWidget {
  final String avatar;
  final String name;

  const StoryUserInfo({super.key, required this.avatar, required this.name});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(
          radius: 20,
          backgroundImage: NetworkImage(avatar),
        ),
        const SizedBox(width: 12),
        Text(
          name,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
