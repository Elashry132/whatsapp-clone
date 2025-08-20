import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:whatsapp_clone/features/chat/data/chat_dummy_data.dart';
import 'package:whatsapp_clone/features/status/logic/status_cubit/status_state.dart';

class StatusCubit extends Cubit<StatusState> {
  final DataDummy data;

  StatusCubit({required this.data}) : super(StatusInitial());

  void loadStatuses() {
    try {
      emit(StatusLoading());
      final stories = data.stories; 
      emit(StatusLoaded(stories: stories));
    } catch (e) {
      emit(StatusError(message: e.toString()));
    }
  }

  void markViewed(int index) {
    if (state is StatusLoaded) {
      final currentStories = List.of((state as StatusLoaded).stories);
      currentStories[index].isViewed = true; 
      emit(StatusLoaded(stories: currentStories));
    }
  }
}
