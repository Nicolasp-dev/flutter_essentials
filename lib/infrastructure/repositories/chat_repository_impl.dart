import 'package:flutter_essentials/domain/datasources/chat_datasource.dart';
import 'package:flutter_essentials/domain/entities/message.dart';
import 'package:flutter_essentials/domain/repositories/chat_repository.dart';

class ChatRepositoryImpl implements ChatRepository {
  final ChatDatasource chatDatasource;

  ChatRepositoryImpl({
    required this.chatDatasource
  });

  @override
  Future<Message> getAnswer() {
    return chatDatasource.getAnswer();
  }
}