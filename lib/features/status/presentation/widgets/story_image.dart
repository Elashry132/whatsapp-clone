import 'package:flutter/material.dart';

class StoryImage extends StatelessWidget {
  final String url;

  const StoryImage({super.key, required this.url});

  @override
  Widget build(BuildContext context) {
    return Image.network(
      url,
      fit: BoxFit.cover,
      width: double.infinity,
      height: double.infinity,
    );
  }
}
