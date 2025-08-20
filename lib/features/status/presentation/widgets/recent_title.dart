import 'package:flutter/material.dart';

class RecentTitle extends StatelessWidget {
  final ThemeData theme;
  final String title;

  const RecentTitle({super.key, required this.theme, this.title = "Recent updates"});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: theme.colorScheme.onSurface.withOpacity(0.6),
        ),
      ),
    );
  }
}
