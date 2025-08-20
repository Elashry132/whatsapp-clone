import 'package:flutter/material.dart';
import 'package:whatsapp_clone/features/status/model/story_model.dart';
import 'package:whatsapp_clone/features/status/presentation/screens/story_view_screen.dart';

class MyStatusTile extends StatelessWidget {
  final ThemeData theme;
  final List<StoryModel> stories;

  const MyStatusTile({super.key, required this.theme, required this.stories});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const CircleAvatar(
        radius: 25,
        backgroundImage: NetworkImage(
          "https://i.pinimg.com/280x280_RS/42/03/a5/4203a57a78f6f1b1cc8ce5750f614656.jpg",
        ),
      ),
      title: Text("My status", style: TextStyle(color: theme.colorScheme.onSurface)),
      subtitle: Text(
        "Tap to add status update",
        style: TextStyle(color: theme.colorScheme.onSurface.withOpacity(0.6)),
      ),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => StoryViewScreen(stories: stories)),
        );
      },
    );
  }
}
