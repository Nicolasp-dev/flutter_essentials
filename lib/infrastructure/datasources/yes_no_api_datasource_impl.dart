import 'package:dio/dio.dart';
import 'package:flutter_essentials/domain/datasources/chat_datasource.dart';
import 'package:flutter_essentials/domain/entities/message.dart';
import 'package:flutter_essentials/infrastructure/models/yes_no_model.dart';

class YesNoApiDatasourceImpl implements ChatDatasource {
  final _dio = Dio();

  @override
  Future<Message> getAnswer() async {
    final response = await _dio.get('https://yes-no-wtf.vercel.app/api');
    final newMessage = YesNoModel.fromJsonMap(response.data).toMessageEntity();

    return newMessage;
  }
}
