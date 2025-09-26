import 'dart:convert';

class Conversation {
  final String name;
  final String lastMessage;
  final bool isMe; // true = last message sent by me, false = by guest
  final int status; // 0 = send, 1 = delivered, 2 = read (only if isMe == true)
  final int unreadCount; // only if isMe == false
  final String color; // hex color
  final String date; // ISO string

  Conversation({
    required this.name,
    required this.lastMessage,
    required this.isMe,
    required this.status,
    required this.unreadCount,
    required this.color,
    required this.date,
  });

  factory Conversation.fromJson(Map<String, dynamic> json) {
    return Conversation(
      name: json['name'] ?? '',
      lastMessage: json['lastMessage'] ?? '',
      isMe: json['isMe'] ?? false,
      status: json['status'] ?? 0,
      unreadCount: json['unreadCount'] ?? 0,
      color: json['color'] ?? '#FFFFFF',
      date: json['date'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'lastMessage': lastMessage,
      'isMe': isMe,
      'status': status,
      'unreadCount': unreadCount,
      'color': color,
      'date': date,
    };
  }
}

List<Conversation> getConversations() {
  return (jsonDecode('''[
  {
    "name": "Alice",
    "lastMessage": "Hey, how are you?",
    "isMe": true,
    "status": 2,
    "unreadCount": 0,
    "color": "#FF6B6B",
    "date": "2025-09-26T10:15:00Z"
  },
  {
    "name": "Bob",
    "lastMessage": "Let’s meet tomorrow.",
    "isMe": true,
    "status": 1,
    "unreadCount": 0,
    "color": "#4ECDC4",
    "date": "2025-09-25T18:40:00Z"
  },
  {
    "name": "Charlie",
    "lastMessage": "Got it, thanks!",
    "isMe": true,
    "status": 0,
    "unreadCount": 0,
    "color": "#556270",
    "date": "2025-09-24T22:11:00Z"
  },
  {
    "name": "Diana",
    "lastMessage": "Where are you?",
    "isMe": false,
    "status": 0,
    "unreadCount": 3,
    "color": "#C44D58",
    "date": "2025-09-26T09:00:00Z"
  },
  {
    "name": "Ethan",
    "lastMessage": "I’ll call you later.",
    "isMe": true,
    "status": 1,
    "unreadCount": 0,
    "color": "#FFA07A",
    "date": "2025-09-23T13:33:00Z"
  },
  {
    "name": "Fatima",
    "lastMessage": "Can you send me the file?",
    "isMe": true,
    "status": 2,
    "unreadCount": 0,
    "color": "#9B59B6",
    "date": "2025-09-26T06:45:00Z"
  },
  {
    "name": "George",
    "lastMessage": "Happy birthday 🎉",
    "isMe": false,
    "status": 0,
    "unreadCount": 1,
    "color": "#2980B9",
    "date": "2025-09-21T19:20:00Z"
  },
  {
    "name": "Huda",
    "lastMessage": "Okay, noted.",
    "isMe": true,
    "status": 1,
    "unreadCount": 0,
    "color": "#E67E22",
    "date": "2025-09-26T07:10:00Z"
  },
  {
    "name": "Isaac",
    "lastMessage": "See you soon.",
    "isMe": true,
    "status": 2,
    "unreadCount": 0,
    "color": "#16A085",
    "date": "2025-09-19T21:00:00Z"
  },
  {
    "name": "Jasmine",
    "lastMessage": "Can we reschedule?",
    "isMe": false,
    "status": 0,
    "unreadCount": 5,
    "color": "#8E44AD",
    "date": "2025-09-20T08:45:00Z"
  },
  {
    "name": "Kevin",
    "lastMessage": "Yes, I’m free.",
    "isMe": true,
    "status": 1,
    "unreadCount": 0,
    "color": "#2ECC71",
    "date": "2025-09-26T05:00:00Z"
  },
  {
    "name": "Lina",
    "lastMessage": "Good morning ☀️",
    "isMe": true,
    "status": 2,
    "unreadCount": 0,
    "color": "#D35400",
    "date": "2025-09-25T07:25:00Z"
  },
  {
    "name": "Mohamed",
    "lastMessage": "Where’s the document?",
    "isMe": false,
    "status": 0,
    "unreadCount": 2,
    "color": "#1ABC9C",
    "date": "2025-09-26T02:15:00Z"
  },
  {
    "name": "Nora",
    "lastMessage": "I miss you ❤️",
    "isMe": true,
    "status": 1,
    "unreadCount": 0,
    "color": "#E74C3C",
    "date": "2025-09-18T15:20:00Z"
  },
  {
    "name": "Omar",
    "lastMessage": "Check your email.",
    "isMe": true,
    "status": 2,
    "unreadCount": 0,
    "color": "#3498DB",
    "date": "2025-09-17T11:00:00Z"
  },
  {
    "name": "Priya",
    "lastMessage": "All the best!",
    "isMe": false,
    "status": 0,
    "unreadCount": 1,
    "color": "#9C27B0",
    "date": "2025-09-22T12:10:00Z"
  },
  {
    "name": "Qasim",
    "lastMessage": "Yes, confirmed.",
    "isMe": true,
    "status": 1,
    "unreadCount": 0,
    "color": "#00BCD4",
    "date": "2025-09-26T09:45:00Z"
  },
  {
    "name": "Rania",
    "lastMessage": "See you at 6.",
    "isMe": true,
    "status": 2,
    "unreadCount": 0,
    "color": "#FF5722",
    "date": "2025-09-16T17:25:00Z"
  },
  {
    "name": "Samir",
    "lastMessage": "Bring the documents.",
    "isMe": false,
    "status": 0,
    "unreadCount": 4,
    "color": "#607D8B",
    "date": "2025-09-26T08:20:00Z"
  },
  {
    "name": "Tara",
    "lastMessage": "Thanks 🙏",
    "isMe": true,
    "status": 1,
    "unreadCount": 0,
    "color": "#F39C12",
    "date": "2025-09-14T23:00:00Z"
  },
  {
    "name": "Usman",
    "lastMessage": "Waiting for your reply.",
    "isMe": true,
    "status": 2,
    "unreadCount": 0,
    "color": "#CDDC39",
    "date": "2025-09-13T14:05:00Z"
  },
  {
    "name": "Vera",
    "lastMessage": "Good night 🌙",
    "isMe": false,
    "status": 0,
    "unreadCount": 2,
    "color": "#795548",
    "date": "2025-09-12T22:00:00Z"
  },
  {
    "name": "Waleed",
    "lastMessage": "Sure thing.",
    "isMe": true,
    "status": 1,
    "unreadCount": 0,
    "color": "#009688",
    "date": "2025-09-11T16:45:00Z"
  },
  {
    "name": "Xenia",
    "lastMessage": "Talk later.",
    "isMe": true,
    "status": 2,
    "unreadCount": 0,
    "color": "#3F51B5",
    "date": "2025-09-10T07:30:00Z"
  },
  {
    "name": "Yasir",
    "lastMessage": "I’ll be there.",
    "isMe": false,
    "status": 0,
    "unreadCount": 3,
    "color": "#FF9800",
    "date": "2025-09-26T04:15:00Z"
  }
]
''') as List).map((e) => Conversation.fromJson(e)).toList();
}
