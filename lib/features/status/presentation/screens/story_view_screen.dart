import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:whatsapp_clone/features/status/logic/story_cubit/story_cubit.dart';
import 'package:whatsapp_clone/features/status/logic/story_cubit/story_state.dart';
import 'package:whatsapp_clone/features/status/presentation/widgets/story_progress_bar.dart';
import 'package:whatsapp_clone/features/status/model/story_model.dart';

class StoryViewScreen extends StatefulWidget {
  final List<StoryModel> stories;
  final int initialIndex;

  const StoryViewScreen({
    super.key,
    required this.stories,
    this.initialIndex = 0,
  });

  @override
  State<StoryViewScreen> createState() => _StoryViewScreenState();
}

class _StoryViewScreenState extends State<StoryViewScreen>
    with SingleTickerProviderStateMixin {
  late PageController _pageController;
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: widget.initialIndex);
    _animationController = AnimationController(vsync: this);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<StoryCubit>().markViewed();
      _startAnimation();
    });
  }

  void _startAnimation() {
    final state = context.read<StoryCubit>().state;
    if (state is! StoryLoaded) return;

    final currentStory =
        state.stories[state.currentUserIndex].stories[state.currentStoryIndex];

    _animationController.duration = currentStory.duration;
    _animationController.forward(from: 0);

    _animationController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        context.read<StoryCubit>().nextStory();
      }
    });
  }

  void _onTapDown(TapDownDetails details) {
    final screenWidth = MediaQuery.of(context).size.width;
    if (details.globalPosition.dx < screenWidth / 2) {
      context.read<StoryCubit>().previousStory();
    } else {
      context.read<StoryCubit>().nextStory();
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<StoryCubit, StoryState>(
      listener: (context, state) {
        if (state is StoryLoaded) {
          _animationController.reset();
          _startAnimation();
        }
      },
      builder: (context, state) {
        if (state is! StoryLoaded) return const SizedBox.shrink();

        final currentUser = state.stories[state.currentUserIndex];
        final currentStory = currentUser.stories[state.currentStoryIndex];

        return Scaffold(
          backgroundColor: Colors.black,
          body: GestureDetector(
            onTapDown: _onTapDown,
            onLongPress: () => _animationController.stop(),
            onLongPressEnd: (_) => _animationController.forward(),
            child: Stack(
              children: [
                StoryImageWidget(
                  pageController: _pageController,
                  stories: state.stories,
                  currentStoryIndex: state.currentStoryIndex,
                ),
                StoryProgressWidget(
                  currentStoryIndex: state.currentStoryIndex,
                  animationController: _animationController,
                  totalStories: currentUser.stories.length,
                ),
                StoryUserInfoWidget(
                    userAvatar: currentUser.userAvatar,
                    userName: currentUser.userName),
                if (currentStory.caption.isNotEmpty)
                  StoryCaptionWidget(caption: currentStory.caption),
              ],
            ),
          ),
        );
      },
    );
  }
}


class StoryImageWidget extends StatelessWidget {
  final PageController pageController;
  final List<StoryModel> stories;
  final int currentStoryIndex;

  const StoryImageWidget({
    super.key,
    required this.pageController,
    required this.stories,
    required this.currentStoryIndex,
  });

  @override
  Widget build(BuildContext context) {
    return PageView.builder(
      controller: pageController,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: stories.length,
      itemBuilder: (context, userIndex) {
        final story = stories[userIndex].stories[currentStoryIndex];
        return Image.network(
          story.content,
          fit: BoxFit.cover,
          width: double.infinity,
          height: double.infinity,
        );
      },
    );
  }
}

class StoryProgressWidget extends StatelessWidget {
  final int currentStoryIndex;
  final AnimationController animationController;
  final int totalStories;

  const StoryProgressWidget({
    super.key,
    required this.currentStoryIndex,
    required this.animationController,
    required this.totalStories,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 40,
      left: 8,
      right: 8,
      child: Row(
        children: List.generate(
          totalStories,
          (index) => Expanded(
            child: StoryProgressBar(
              index: index,
              currentIndex: currentStoryIndex,
              total: totalStories,
              animationController: animationController,
            ),
          ),
        ),
      ),
    );
  }
}

class StoryUserInfoWidget extends StatelessWidget {
  final String userAvatar;
  final String userName;

  const StoryUserInfoWidget(
      {super.key, required this.userAvatar, required this.userName});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 70,
      left: 16,
      child: Row(
        children: [
          CircleAvatar(radius: 20, backgroundImage: NetworkImage(userAvatar)),
          const SizedBox(width: 12),
          Text(
            userName,
            style: const TextStyle(
                color: Colors.white, fontSize: 16, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}

class StoryCaptionWidget extends StatelessWidget {
  final String caption;

  const StoryCaptionWidget({super.key, required this.caption});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 100,
      left: 20,
      right: 20,
      child: Text(
        caption,
        textAlign: TextAlign.center,
        style: const TextStyle(
            color: Colors.white, fontSize: 16, fontWeight: FontWeight.w500),
      ),
    );
  }
}
