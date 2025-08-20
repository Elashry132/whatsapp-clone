
import 'package:whatsapp_clone/features/call/model/call_model.dart';

abstract class CallState  {
  const CallState();

  @override
  List<Object?> get props => [];
}

class CallInitial extends CallState {}

class CallLoading extends CallState {}

class CallLoaded extends CallState {
  final List<CallModel> calls;
  const CallLoaded(this.calls);

  @override
  List<Object?> get props => [calls];
}

class CallError extends CallState {
  final String message;
  const CallError(this.message);

  @override
  List<Object?> get props => [message];
}
