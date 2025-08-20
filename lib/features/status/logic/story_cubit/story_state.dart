import 'package:whatsapp_clone/features/status/model/story_model.dart';

abstract class StoryState {
  const StoryState();
}

class StoryInitial extends StoryState {}

class StoryLoaded extends StoryState {
  final List<StoryModel> stories;
  final int currentUserIndex;
  final int currentStoryIndex;

  const StoryLoaded({
    required this.stories,
    this.currentUserIndex = 0,
    this.currentStoryIndex = 0,
  });

  StoryLoaded copyWith({
    List<StoryModel>? stories,
    int? currentUserIndex,
    int? currentStoryIndex,
  }) {
    return StoryLoaded(
      stories: stories ?? this.stories,
      currentUserIndex: currentUserIndex ?? this.currentUserIndex,
      currentStoryIndex: currentStoryIndex ?? this.currentStoryIndex,
    );
  }
}

class StoryError extends StoryState {
  final String message;
  const StoryError(this.message);
}

class StoryCompleted extends StoryState {}