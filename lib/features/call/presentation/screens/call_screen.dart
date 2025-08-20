import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:whatsapp_clone/features/call/cubit/call_cubit.dart';
import 'package:whatsapp_clone/features/call/cubit/call_state.dart';
import 'package:whatsapp_clone/features/call/presentation/widgets/call_list.dart';
import 'package:whatsapp_clone/features/call/presentation/widgets/recent_header.dart';
import 'package:whatsapp_clone/features/chat/data/chat_dummy_data.dart';
import 'package:whatsapp_clone/features/call/presentation/widgets/link_widget.dart';

class CallScreen extends StatelessWidget {
  const CallScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CallCubit(DataDummy())..loadCalls(),
      child: BlocBuilder<CallCubit, CallState>(
        builder: (context, state) {
          if (state is CallLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is CallLoaded) {
            final calls = state.calls;
            return SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 20.0),
                  const LinkWidget(),
                  const RecentHeader(),
                  CallList(calls: calls),
                ],
              ),
            );
          } else if (state is CallError) {
            return Center(child: Text(state.message));
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}
