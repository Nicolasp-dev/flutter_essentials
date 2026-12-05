import 'package:flutter/material.dart';
import 'package:flutter_essentials/domain/entities/message.dart';
import 'package:flutter_essentials/domain/repositories/chat_repository.dart';

class ChatProvider extends ChangeNotifier {
  final ScrollController chatScrollController = ScrollController();
  final ChatRepository chatRepository;

  ChatProvider({
    required this.chatRepository
  });

  @override
  void dispose() {
    chatScrollController.dispose();
    super.dispose();
  }

  List<Message> messages = [
    Message(text: 'Hello!', origin: Origin.external),
    Message(text: 'Ask me a question?', origin: Origin.external)
  ];

  Future<void> sendMessage(String text) async {
    if (text.isEmpty) return;

    final newMessage = Message(text: text, origin: Origin.local);
    messages.add(newMessage);

    if (text.endsWith('?')) {
      externalMessage();
    }

    notifyListeners();
    moveScrollToBottom();
  }

  Future<void> externalMessage() async {
    final externalMessage = await chatRepository.getAnswer();
    messages.add(externalMessage);

    notifyListeners();
    moveScrollToBottom();
  }

  Future<void> moveScrollToBottom() async {
    await Future.delayed(const Duration(milliseconds: 100));

    chatScrollController.animateTo(
      chatScrollController.position.maxScrollExtent,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut
    );
  }
}