import 'package:flutter/material.dart';

class GroupScreen extends StatelessWidget {
  const GroupScreen({Key? key}) : super(key: key);

  static const String _titleGroup = "Introducing the Communities feature";
  static const String _textGroup =
      "Easily organize your related groups and send notices. "
      "Now your communities, like neighborhoods and schools, can have their own space.";

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 25.0),
      child: Column(
        children: [
          _buildCommunityImage(),
          const SizedBox(height: 20),
          Text(
            _titleGroup,
            textAlign: TextAlign.center,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
              color: theme.colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10.0),
            child: Text(
              _textGroup,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                height: 1.5,
                color: theme.colorScheme.onSurface.withOpacity(0.6),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCommunityImage() {
    return Container(
      height: 150,
      width: 250,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage("assets/comunity.png"),
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
