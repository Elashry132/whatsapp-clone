import 'package:flutter/material.dart';
import 'package:whatsapp_clone/features/status/presentation/widgets/story_progress_bar.dart';

class StoryProgressIndicators extends StatelessWidget {
  final int total;
  final int currentIndex;
  final AnimationController animationController;

  const StoryProgressIndicators({
    super.key,
    required this.total,
    required this.currentIndex,
    required this.animationController,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(
        total,
        (index) => Expanded(
          child: StoryProgressBar(
            index: index,
            currentIndex: currentIndex,
            total: total,
            animationController: animationController,
          ),
        ),
      ),
    );
  }
}
