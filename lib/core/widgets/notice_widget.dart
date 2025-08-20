import 'package:flutter/material.dart';

class NoticeWidget extends StatelessWidget {
  const NoticeWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(
            Icons.lock,
            semanticLabel: 'Encrypted',
            color: colorScheme.onSurface.withOpacity(0.6),
            size: 16.0,
          ),
          const SizedBox(width: 6.0),
          Flexible(
            child: RichText(
              maxLines: 4,
              textAlign: TextAlign.center,
              text: TextSpan(
                style: const TextStyle(fontSize: 14.5, height: 1.4),
                children: <TextSpan>[
                  TextSpan(
                    text: 'Tus mensajes personales están ',
                    style: TextStyle(
                      color: colorScheme.onSurface.withOpacity(0.7),
                    ),
                  ),
                  TextSpan(
                    text: 'cifrados de extremo a extremo.',
                    style: TextStyle(
                      color: colorScheme.secondary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
