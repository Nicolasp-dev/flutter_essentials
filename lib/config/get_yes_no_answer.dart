import 'package:dio/dio.dart';
import 'package:flutter_essentials/domain/entities/message.dart';
import 'package:flutter_essentials/infrastructure/models/yes_no_model.dart';

class GetYesNoAnswer {
  final _dio = Dio();

  Future<Message> getAnswer() async {
    final response = await _dio.get('https://yes-no-wtf.vercel.app/api');
    final yesNoModel = YesNoModel.fromJsonMap(response.data);

    return yesNoModel.toMessageEntity();
  }
}