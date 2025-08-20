import 'package:flutter/material.dart';

class StoryProgressBar extends StatelessWidget {
  final int index;
  final int currentIndex;
  final int total;
  final AnimationController animationController;

  const StoryProgressBar({
    super.key,
    required this.index,
    required this.currentIndex,
    required this.total,
    required this.animationController,
  });

  @override
  Widget build(BuildContext context) {
    if (index < currentIndex) {
   
      return const Expanded(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 2),
          child: LinearProgressIndicator(
            value: 1,
            backgroundColor: Colors.white24,
            valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
          ),
        ),
      );
    } else if (index == currentIndex) {
    
      return Expanded(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 2),
          child: AnimatedBuilder(
            animation: animationController,
            builder: (context, child) {
              return LinearProgressIndicator(
                value: animationController.value,
                backgroundColor: Colors.white24,
                valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
              );
            },
          ),
        ),
      );
    } else {
   
   
      return const Expanded(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 2),
          child: LinearProgressIndicator(
            value: 0,
            backgroundColor: Colors.white24,
            valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
          ),
        ),
      );
    }
  }
}
