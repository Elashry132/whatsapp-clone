import 'package:flutter/material.dart';

class LinkWidget extends StatelessWidget {
  const LinkWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return ListTile(
      onTap: () {
       
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
              content: Text("Link creation feature is not implemented yet.")),
        );
      },
      leading: Transform(
        alignment: Alignment.center,
        transform: Matrix4.rotationZ(-0.7),
        child: CircleAvatar(
          radius: 25,
          backgroundColor: colorScheme.primary,
          child: Icon(
            Icons.link,
            color: colorScheme.onPrimary,
            size: 25,
          ),
        ),
      ),
      title: Text(
        "Create call link",
        style: TextStyle(
          fontWeight: FontWeight.w600,
          color: colorScheme.onSurface,
        ),
      ),
      subtitle: Text(
        "Share a link for your WhatsApp call.",
        style: TextStyle(
          color: colorScheme.onSurface.withOpacity(0.6),
        ),
      ),
    );
  }
}
