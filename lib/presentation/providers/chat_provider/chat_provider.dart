import 'package:flutter/material.dart';
import 'package:flutter_essentials/config/get_yes_no_answer.dart';
import 'package:flutter_essentials/domain/entities/message.dart';

class ChatProvider extends ChangeNotifier {
  final ScrollController chatScrollController = ScrollController();
  final GetYesNoAnswer getYesNoAnswer = GetYesNoAnswer();

  List<Message> messages = [
    Message(text: 'Hello!', origin: Origin.external),
    Message(text: 'How are you?', origin: Origin.external),
    Message(text: 'Ey Ey Ey!!', origin: Origin.local)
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
    final externalMessage = await getYesNoAnswer.getAnswer();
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