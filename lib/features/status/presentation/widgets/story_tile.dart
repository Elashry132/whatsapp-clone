import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:whatsapp_clone/features/status/logic/status_cubit/status_cubit.dart';
import 'package:whatsapp_clone/features/status/logic/story_cubit/story_cubit.dart';
import 'package:whatsapp_clone/features/status/model/story_model.dart';
import 'package:whatsapp_clone/features/status/presentation/screens/story_view_screen.dart';

class StoryTile extends StatelessWidget {
  final ThemeData theme;
  final dynamic story;
  final int index;
  final List<StoryModel> stories;

  const StoryTile({
    super.key,
    required this.theme,
    required this.story,
    required this.index,
    required this.stories,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(2),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: story.isViewed ? Colors.grey : theme.colorScheme.secondary,
            width: 2,
          ),
        ),
        child: CircleAvatar(
          radius: 22,
          backgroundImage: NetworkImage(story.userAvatar ?? ""),
        ),
      ),
      title: Text(
        story.userName,
        style: TextStyle(
          color: theme.colorScheme.onSurface,
          fontWeight: FontWeight.w500,
        ),
      ),
      subtitle: Text(
        _formatTime(story.timestamp),
        style: TextStyle(color: theme.colorScheme.onSurface.withOpacity(0.6)),
      ),
      onTap: () {
        context.read<StatusCubit>().markViewed(index);
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => BlocProvider(
              create: (_) => StoryCubit(stories: stories),
              child: StoryViewScreen(stories: stories, initialIndex: index),
            ),
          ),
        );
      },
    );
  }

  String _formatTime(DateTime timestamp) {
    final now = DateTime.now();
    final diff = now.difference(timestamp);

    if (diff.inMinutes < 1) return "Just now";
    if (diff.inMinutes < 60) return "${diff.inMinutes} minutes ago";
    if (diff.inHours < 24) return "${diff.inHours} hours ago";
    return "${diff.inDays} days ago";
  }
}
