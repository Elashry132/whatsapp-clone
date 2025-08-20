class StoryModel {
  final String userAvatar;
  final String userName;
  final List<StoryItem> stories;
  final DateTime timestamp;
   bool isViewed;

   StoryModel({
    required this.userAvatar,
    required this.userName,
    required this.stories,
    required this.timestamp,
    this.isViewed = false,
  });
}

class StoryItem {
  final String content;
  final String caption;
  final Duration duration;

  const StoryItem({
    required this.content,
    this.caption = '',
    this.duration = const Duration(seconds: 5),
  });
}
