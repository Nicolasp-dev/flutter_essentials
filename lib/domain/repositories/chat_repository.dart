import 'package:flutter_essentials/domain/entities/message.dart';

abstract class ChatRepository {
  Future<Message> getAnswer();
}
