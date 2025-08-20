import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:whatsapp_clone/features/chat/data/chat_dummy_data.dart';
import 'package:whatsapp_clone/features/status/logic/status_cubit/status_cubit.dart';
import 'package:whatsapp_clone/features/status/logic/status_cubit/status_state.dart';
import 'package:whatsapp_clone/features/status/presentation/widgets/my_Status_tile.dart';
import 'package:whatsapp_clone/features/status/presentation/widgets/recent_title.dart';
import 'package:whatsapp_clone/features/status/presentation/widgets/story_tile.dart';

class StatusScreen extends StatelessWidget {
  final DataDummy data;

  const StatusScreen({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return BlocProvider(
      create: (_) => StatusCubit(data: data)..loadStatuses(),
      child: BlocBuilder<StatusCubit, StatusState>(
        builder: (context, state) {
          if (state is StatusLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is StatusLoaded) {
            final stories = state.stories;

            return ListView(
              children: [
                MyStatusTile(theme: theme, stories: stories),
                RecentTitle(theme: theme),
                ...stories.asMap().entries.map(
                      (entry) => StoryTile(
                        theme: theme,
                        story: entry.value,
                        index: entry.key,
                        stories: stories,
                      ),
                    ),
              ],
            );
          } else if (state is StatusError) {
            return Center(child: Text(state.message));
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}
