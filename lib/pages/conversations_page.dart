import 'package:chati/models/conversation.dart';
import 'package:chati/pages/message_page.dart';
import 'package:chati/pages/profile_page.dart';
import 'package:chati/utils/build_context_ext.dart';
import 'package:chati/utils/parse_color.dart';
import 'package:flutter/material.dart';

class ConversationsPage extends StatelessWidget {
  const ConversationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final conversations = getConversations();

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(
              width: MediaQuery.of(context).size.width,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25),
                child: Stack(
                  children: [
                    IconButton(
                      padding: EdgeInsets.zero,
                      onPressed: () => context.goTo(const ProfilePage()),
                      icon: CircleAvatar(
                        radius: 25,
                        backgroundColor: context.colorScheme.secondaryContainer,
                      ),
                    ),
                    Positioned(
                      top: 0,
                      bottom: 0,
                      left: 0,
                      right: 0,
                      child: Center(
                        child: Text(
                          'Conversations',
                          style: context.textTheme.titleLarge,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(
              height: 15,
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 25),
              child: SearchBar(
                elevation: WidgetStatePropertyAll(0),
                hintText: 'Search conversation...',
                padding: WidgetStatePropertyAll(
                  EdgeInsets.symmetric(horizontal: 15),
                ),
                trailing: [
                  Icon(
                    Icons.search,
                  )
                ],
              ),
            ),
            const SizedBox(
              height: 15,
            ),
            Expanded(
              child: ListView.builder(
                itemCount: conversations.length,
                itemBuilder: (context, index) {
                  final conversation = conversations[index];

                  return ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 25),
                    onTap: () => context.goTo(const MessagePage()),
                    leading: CircleAvatar(
                      radius: 25,
                      backgroundColor: parseColor(conversation.color),
                      child: Text(conversation.name[0]),
                    ),
                    title: Text(
                      conversation.name,
                    ),
                    subtitle: Text(
                      conversation.lastMessage,
                    ),
                    trailing: Builder(
                      builder: (context) {
                        if (conversation.isMe) {
                          if (conversation.status == 0) {
                            return const Icon(Icons.check);
                          } else if (conversation.status == 1) {
                            return const Icon(Icons.checklist_sharp);
                          } else {
                            return const Icon(
                              Icons.checklist_sharp,
                              color: Colors.blue,
                            );
                          }
                        } else {
                          return Badge.count(
                            count: conversation.unreadCount,
                            padding: const EdgeInsets.all(5),
                          );
                        }
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _goToContacts,
        elevation: 1,
        child: const Icon(
          Icons.person,
        ),
      ),
    );
  }

  void _goToProfile(BuildContext context) {}

  void _goToContacts() {}
}
