import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:whatsapp_clone/features/call/cubit/call_state.dart';

import 'package:whatsapp_clone/features/chat/data/chat_dummy_data.dart';


class CallCubit extends Cubit<CallState> {
  final DataDummy data;

  CallCubit(this.data) : super(CallInitial());

  void loadCalls() async {
    emit(CallLoading());
    try {
   
      await Future.delayed(const Duration(milliseconds: 500));
      emit(CallLoaded(data.calls));
    } catch (e) {
      emit(const CallError("Failed to load calls"));
    }
  }
}
