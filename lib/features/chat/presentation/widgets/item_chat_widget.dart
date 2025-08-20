import 'package:flutter/material.dart';
import 'package:whatsapp_clone/features/chat/model/chat_model.dart';
import 'package:whatsapp_clone/features/chat/presentation/screens/chat_detail_screen.dart';



class ItemChatWidget extends StatelessWidget {
  final ChatModel data;
  
  const ItemChatWidget({super.key, required this.data});
  
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;
    
    final String timeString = data.time.substring(0,2);
    final int stringToNumber = int.parse(timeString);
    final String pmOram = stringToNumber > 12 ? " p.m." : " a.m.";
    
    return ListTile(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ChatDetailScreen(
              name: data.name,
              image: data.avatar,
            ),
          ),
        );
      },
      leading: CircleAvatar(
        backgroundColor: colorScheme.surface.withOpacity(0.5),
        backgroundImage: NetworkImage(data.avatar),
        radius: 22,
      ),
      title: Text(
        data.name,
        style: textTheme.bodyMedium?.copyWith(
          fontWeight: FontWeight.w500,
        ),
      ),
      subtitle: Text(
        data.isTyping ? "typing..." : data.message ?? "",
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          color: data.isTyping ? colorScheme.secondary : theme.textTheme.bodyMedium?.color?.withOpacity(0.6),
        ),
      ),
      trailing: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "${data.time}$pmOram",
            style: TextStyle(
              fontWeight: FontWeight.w400,
              fontSize: 13.0,
              color: theme.textTheme.bodyMedium?.color?.withOpacity(0.6),
            ),
          ),
          const SizedBox(height: 4),
          data.countMessage > 0
              ? Container(
                  padding: const EdgeInsets.all(6.0),
                  decoration: BoxDecoration(
                    color: colorScheme.secondary,
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    data.countMessage.toString(),
                    style: TextStyle(
                      color: colorScheme.onSecondary,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                )
              : const SizedBox(),
        ],
      ),
    );
  }
}