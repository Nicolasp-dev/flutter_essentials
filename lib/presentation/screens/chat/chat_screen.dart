import 'package:flutter/material.dart';
import 'package:flutter_essentials/presentation/providers/chat_provider/chat_provider.dart';
import 'package:flutter_essentials/presentation/screens/chat/widgets/bubble_message.dart';
import 'package:flutter_essentials/presentation/screens/chat/widgets/message_field_box.dart';
import 'package:provider/provider.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('New Page'),
        centerTitle: true,
        leading: Padding(
          padding: const EdgeInsets.all(10),
          child: Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: Theme.of(context).colorScheme.primary,
                width: 0.5,
              ),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 3,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: const CircleAvatar(
              backgroundImage: NetworkImage(
                'https://cdn.vectorstock.com/i/1000v/31/67/robot-chatbot-icon-modern-bot-sign-vector-27973167.jpg',
              ),
            ),
          ),
        ),
      ),
      body: _ChatView(),
    );
  }
}

class _ChatView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
   final chatProvider = context.watch<ChatProvider>();
   
    return  SafeArea(
      child: Padding(
        padding: const EdgeInsets.only(top: 10, left: 10, right: 10),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                controller: chatProvider.chatScrollController,
                itemCount: chatProvider.messages.length,
                itemBuilder: (context, i) {
                  final message = chatProvider.messages[i];

                  return BubbleMessage(message: message);
                },
              ),
            ),
            MessageFieldBox(
              onValue: chatProvider.sendMessage
            )
          ],
        ),
      ),
    );
  }
}
