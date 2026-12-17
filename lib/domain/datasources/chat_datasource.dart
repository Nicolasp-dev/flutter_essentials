import 'package:flutter_essentials/domain/entities/message.dart';

abstract class ChatDatasource {
  Future<Message> getAnswer();
}
