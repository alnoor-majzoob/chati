import 'dart:convert';

import 'package:chati/utils/build_context_ext.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class MessagePage extends StatelessWidget {
  const MessagePage({super.key});

  @override
  Widget build(BuildContext context) {
    final msgs = getMessages();

    return Scaffold(
      appBar: AppBar(
        title: const ListTile(
          leading: CircleAvatar(),
          contentPadding: EdgeInsets.zero,
          title: Text('Alnoor Majzoob'),
          subtitle: Text('online'),
        ),
        backgroundColor: Colors.transparent,
        scrolledUnderElevation: 0,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(25).copyWith(
            bottom: 0,
          ),
          child: Stack(
            children: [
              Positioned.fill(
                child: ListView.builder(
                  itemCount: msgs.length + 1,
                  itemBuilder: (context, index) {
                    if (index == msgs.length) {
                      return const SizedBox(
                        height: 70,
                      );
                    }

                    final message = msgs[index];
                    final dateFormatter = DateFormat.yMMMd();

                    return Row(
                      mainAxisAlignment: message.isMe
                          ? MainAxisAlignment.start
                          : MainAxisAlignment.end,
                      children: [
                        Container(
                            constraints: BoxConstraints(
                              maxWidth: MediaQuery.of(context).size.width * 0.7,
                            ),
                            margin: const EdgeInsets.symmetric(
                              vertical: 5,
                            ),
                            padding: const EdgeInsets.all(15),
                            decoration: BoxDecoration(
                              color: message.isMe
                                  ? context.colorScheme.primaryContainer
                                  : context.colorScheme.secondaryContainer,
                              borderRadius: BorderRadius.only(
                                topLeft: const Radius.circular(18),
                                topRight: const Radius.circular(18),
                                bottomLeft: !message.isMe
                                    ? const Radius.circular(18)
                                    : const Radius.circular(4),
                                bottomRight: !message.isMe
                                    ? const Radius.circular(4)
                                    : const Radius.circular(18),
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  message.text,
                                  style:
                                      context.textTheme.titleMedium?.copyWith(
                                    letterSpacing: 0.5,
                                    fontWeight: FontWeight.w300,
                                  ),
                                ),
                                const SizedBox(
                                  height: 6,
                                ),
                                Text(
                                  dateFormatter.format(message.date),
                                  style: context.textTheme.bodySmall?.copyWith(
                                    letterSpacing: 0.5,
                                    fontWeight: FontWeight.w300,
                                    color: context.colorScheme.onSurface
                                        .withOpacity(0.7),
                                  ),
                                ),
                              ],
                            )),
                      ],
                    );
                  },
                ),
              ),
              Positioned(
                bottom: 5,
                left: 0,
                right: 0,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 25, vertical: 5)
                          .copyWith(
                    right: 15,
                  ),
                  decoration: BoxDecoration(
                    color:
                        context.colorScheme.surfaceContainer.withOpacity(0.7),
                    borderRadius: BorderRadius.circular(35),
                  ),
                  child: Row(
                    children: [
                      const Expanded(
                        child: TextField(
                          decoration: InputDecoration(
                              border: InputBorder.none,
                              hintText: 'Enter message...'),
                        ),
                      ),
                      IconButton(
                        onPressed: _onSend,
                        icon: const Icon(
                          Icons.send,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _onSend() {}
}

const messages = '''
[  
  { "text": "Cool, any bugs so far?", "date": "2025-09-25T09:07:45", "isMe": false },
  { "text": "A few. Mostly validation issues.", "date": "2025-09-25T09:08:10", "isMe": true },
  { "text": "Let me know if I can help test.", "date": "2025-09-25T09:08:30", "isMe": false },
  { "text": "That would be awesome.", "date": "2025-09-25T09:09:00", "isMe": true },
  { "text": "Okay, I’ll test it this afternoon.", "date": "2025-09-25T09:09:20", "isMe": false },
  { "text": "Thanks!", "date": "2025-09-25T09:09:35", "isMe": true },
  { "text": "Did you push the latest code?", "date": "2025-09-25T09:10:00", "isMe": false },
  { "text": "Yes, pushed to dev branch.", "date": "2025-09-25T09:10:30", "isMe": true },
  { "text": "Great. I’ll pull and test now.", "date": "2025-09-25T09:11:00", "isMe": false },
  { "text": "Ping me if anything breaks.", "date": "2025-09-25T09:11:20", "isMe": true },
  { "text": "Will do!", "date": "2025-09-25T09:11:40", "isMe": false },
  { "text": "👍", "date": "2025-09-25T09:11:50", "isMe": true }
]
''';

List<Message> getMessages() {
  return (jsonDecode(messages) as List)
      .map((e) => Message.fromJson(e))
      .toList();
}

class Message {
  final String text;
  final DateTime date;
  final bool isMe;

  Message({
    required this.text,
    required this.date,
    required this.isMe,
  });

  // Deserialize from JSON
  factory Message.fromJson(Map<String, dynamic> json) {
    return Message(
      text: json['text'] as String,
      date: DateTime.parse(json['date']),
      isMe: json['isMe'] as bool,
    );
  }

  // Serialize to JSON
  Map<String, dynamic> toJson() {
    return {
      'text': text,
      'date': date.toIso8601String(),
      'isMe': isMe,
    };
  }
}
