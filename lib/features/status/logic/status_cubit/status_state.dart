import 'package:whatsapp_clone/features/chat/data/chat_dummy_data.dart';
import 'package:whatsapp_clone/features/status/model/story_model.dart';

abstract class StatusState {
  const StatusState();
}

class StatusInitial extends StatusState {}

class StatusLoading extends StatusState {}

class StatusLoaded extends StatusState {
  final List<StoryModel> stories;

  const StatusLoaded({required this.stories});
}

class StatusError extends StatusState {
  final String message;

  const StatusError({required this.message});
}
