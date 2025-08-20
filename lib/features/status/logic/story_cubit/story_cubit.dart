import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:whatsapp_clone/features/status/model/story_model.dart';
import 'story_state.dart';

class StoryCubit extends Cubit<StoryState> {
  StoryCubit({required List<StoryModel> stories})
      : super(StoryLoaded(stories: stories));

  void nextStory() {
    if (state is! StoryLoaded) return;
    final currentState = state as StoryLoaded;
    final userStories =
        currentState.stories[currentState.currentUserIndex].stories;

    if (currentState.currentStoryIndex < userStories.length - 1) {
      emit(currentState.copyWith(
          currentStoryIndex: currentState.currentStoryIndex + 1));
    } else {
      nextUser();
    }
  }

  void previousStory() {
    if (state is! StoryLoaded) return;
    final currentState = state as StoryLoaded;

    if (currentState.currentStoryIndex > 0) {
      emit(currentState.copyWith(
          currentStoryIndex: currentState.currentStoryIndex - 1));
    } else {
      previousUser();
    }
  }

  void nextUser() {
    if (state is! StoryLoaded) return;
    final currentState = state as StoryLoaded;

    if (currentState.currentUserIndex < currentState.stories.length - 1) {
      emit(currentState.copyWith(
        currentUserIndex: currentState.currentUserIndex + 1,
        currentStoryIndex: 0,
      ));
    }
  }

  void previousUser() {
    if (state is! StoryLoaded) return;
    final currentState = state as StoryLoaded;

    if (currentState.currentUserIndex > 0) {
      final prevIndex = currentState.currentUserIndex - 1;
      final prevStories = currentState.stories[prevIndex].stories;
      emit(currentState.copyWith(
        currentUserIndex: prevIndex,
        currentStoryIndex: prevStories.length - 1,
      ));
    }
  }

  void markViewed() {
    if (state is! StoryLoaded) return;
    final currentState = state as StoryLoaded;
    final stories = List<StoryModel>.from(currentState.stories);

    stories[currentState.currentUserIndex].isViewed = true;

    emit(currentState.copyWith(stories: stories));
  }
}
