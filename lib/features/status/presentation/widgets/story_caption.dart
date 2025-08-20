import 'package:flutter/material.dart';

class StoryCaption extends StatelessWidget {
  final String caption;

  const StoryCaption({super.key, required this.caption});

  @override
  Widget build(BuildContext context) {
    if (caption.isEmpty) return const SizedBox.shrink();

    return Positioned(
      bottom: 100,
      left: 20,
      right: 20,
      child: Text(
        caption,
        textAlign: TextAlign.center,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
