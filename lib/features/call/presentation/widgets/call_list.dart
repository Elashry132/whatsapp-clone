import 'package:flutter/material.dart';
import 'package:whatsapp_clone/core/utils/call_utils.dart';
import 'package:whatsapp_clone/features/call/model/call_model.dart';
import 'package:whatsapp_clone/features/call/presentation/widgets/call_title.dart';

class CallList extends StatelessWidget {
  final List<CallModel> calls;

  const CallList({required this.calls, super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      children: calls
          .map((call) => CallTile(
                name: call.name,
                avatar: call.avatar,
                countCalls: call.countCalls,
                answer: call.answered,
                dateText: CallUtils.formatCallDate(
                  call.lastCallDay,
                  call.lastCallMonth,
                  call.time,
                ),
                theme: theme,
              ))
          .toList(),
    );
  }
}