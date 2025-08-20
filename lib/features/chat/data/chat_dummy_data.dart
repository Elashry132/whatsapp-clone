import 'package:whatsapp_clone/features/call/model/call_model.dart';
import 'package:whatsapp_clone/features/chat/model/chat_model.dart';
import 'package:whatsapp_clone/features/chat/model/message_model.dart';
import 'package:whatsapp_clone/features/status/model/story_model.dart';


class DataDummy {
  /// Calls
  final List<CallModel> calls = [
    const CallModel(
      name: "Brother",
      lastCallDay: 5,
      lastCallMonth: 1,
      countCalls: 1,
      answered: true,
      avatar:
          "https://i.pinimg.com/280x280_RS/42/03/a5/4203a57a78f6f1b1cc8ce5750f614656.jpg",
      time: "16:00",
    ),
    const CallModel(
      name: "Brother",
      lastCallDay: 4,
      lastCallMonth: 1,
      countCalls: 1,
      answered: true,
      avatar:
          "https://i.pinimg.com/280x280_RS/42/03/a5/4203a57a78f6f1b1cc8ce5750f614656.jpg",
      time: "08:24",
    ),
    const CallModel(
      name: "Brother",
      lastCallDay: 2,
      lastCallMonth: 0,
      countCalls: 2,
      answered: false,
      avatar:
          "https://i.pinimg.com/280x280_RS/42/03/a5/4203a57a78f6f1b1cc8ce5750f614656.jpg",
      time: "15:40",
    ),
  ];

  /// Messages
  final Map<String, List<MessageModel>> personMessages = {
    'Brother': [
      const MessageModel(message: "Hello", type: "other", time: "10:30"),
      const MessageModel(message: "Hi", type: "me", time: "10:31"),
      const MessageModel(
          message: "today is your turn to cook", type: "me", time: "10:31"),
      const MessageModel(
          message: "yes, I'll cook soup", type: "other", time: "10:32"),
      const MessageModel(message: "mmmmm", type: "me", time: "10:32"),
    ],
    'Josue Torres': [
      const MessageModel(message: "Hi", type: "other", time: "10:30"),
      const MessageModel(
          message: "Hello, How are you?", type: "me", time: "11:31"),
      const MessageModel(message: "I'm fine", type: "other", time: "15:00"),
      const MessageModel(
          message: "Are you study TypeScript?", type: "me", time: "15:32"),
      const MessageModel(
          message: "Yess, soon i come by Rust", type: "other", time: "15:33"),
      const MessageModel(message: "Woowwwww", type: "me", time: "15:35"),
    ],
    'Nelson': [
      const MessageModel(message: "Hello", type: "me", time: "17:09"),
    ],
    'Susana Zapata Ruiz': [
      const MessageModel(message: "Hellooo", type: "other", time: "8:05"),
      const MessageModel(
          message: "Hellooooooooooo", type: "other", time: "8:05"),
      const MessageModel(
          message: "Helloooooooooooooooooooo", type: "other", time: "8:05"),
      const MessageModel(
          message: "can you pass me the python notes?",
          type: "other",
          time: "8:06"),
      const MessageModel(message: "about of AI", type: "other", time: "8:06"),
      const MessageModel(
          message: "Please, send it", type: "other", time: "8:06"),
      const MessageModel(
          message: "Also the OOP with Java.", type: "other", time: "8:07"),
    ],
  };

  /// Chats
  late final List<ChatModel> chats;

  /// Stories
  final List<StoryModel> stories = [
    StoryModel(
      userAvatar:
          "https://images.pexels.com/photos/901236/pexels-photo-901236.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1",
      userName: "Josue Torres",
      timestamp: DateTime.now().subtract(const Duration(hours: 2)),
      stories: [
        const StoryItem(
          content:
              "https://images.pexels.com/photos/1266810/pexels-photo-1266810.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1",
          caption: "Beautiful sunset! 🌅",
        ),
        const StoryItem(
          content:
              "https://images.pexels.com/photos/1261728/pexels-photo-1261728.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1",
          caption: "Coffee time ☕",
        ),
      ],
    ),
    StoryModel(
      userAvatar:
          "https://images.pexels.com/photos/11298964/pexels-photo-11298964.jpeg?auto=compress&cs=tinysrgb&w=1600&lazy=load",
      userName: "Nelson",
      timestamp: DateTime.now().subtract(const Duration(hours: 5)),
      isViewed: true,
      stories: [
        const StoryItem(
          content:
              "https://images.unsplash.com/photo-1503023345310-bd7c1de61c7d?w=1080",
          caption: "New coding setup! 💻",
        ),
      ],
    ),
    StoryModel(
      userAvatar:
          "https://images.pexels.com/photos/3768125/pexels-photo-3768125.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1",
      userName: "Susana Zapata Ruiz",
      timestamp: DateTime.now().subtract(const Duration(hours: 1)),
      stories: [
        const StoryItem(
          content:
              "https://images.pexels.com/photos/3560044/pexels-photo-3560044.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1",
          caption: "Study session 📚",
        ),
      ],
    ),
  ];

  DataDummy() {
    chats = [
      ChatModel(
        avatar:
            "https://i.pinimg.com/280x280_RS/42/03/a5/4203a57a78f6f1b1cc8ce5750f614656.jpg",
        name: "Brother",
        message: personMessages["Brother"]?.last.message,
        time: "12:40",
        date: "12/12",
        isTyping: false,
        countMessage: 0,
      ),
      ChatModel(
        avatar:
            "https://images.pexels.com/photos/901236/pexels-photo-901236.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1",
        name: "Josue Torres",
        message: personMessages["Josue Torres"]?.last.message,
        time: "12:40",
        date: "12/12",
        isTyping: false,
        countMessage: 0,
      ),
      ChatModel(
        avatar:
            "https://images.pexels.com/photos/11298964/pexels-photo-11298964.jpeg?auto=compress&cs=tinysrgb&w=1600&lazy=load",
        name: "Nelson",
        message: personMessages["Nelson"]?.last.message,
        time: "11:50",
        date: "04/10",
        isTyping: false,
        countMessage: 0,
      ),
      ChatModel(
        avatar:
            "https://images.pexels.com/photos/3768125/pexels-photo-3768125.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1",
        name: "Susana Zapata Ruiz",
        message: personMessages["Susana Zapata Ruiz"]?.last.message,
        time: "07:05",
        date: "12/07",
        isTyping: false,
        countMessage: 7,
      ),
    ];
  }
}
