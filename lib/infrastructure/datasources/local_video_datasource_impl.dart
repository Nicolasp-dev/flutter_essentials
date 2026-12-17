import 'package:flutter_essentials/domain/datasources/video_post_datasource.dart';
import 'package:flutter_essentials/domain/entities/video_post.dart';
import 'package:flutter_essentials/infrastructure/models/local_video_model.dart';
import 'package:flutter_essentials/shared/data/local_video_post.dart';

class LocalVideoDatasourceImpl implements VideoPostDatasource {
  @override
  Future<List<VideoPost>> getFavoriteVideosByPage(String userId) {
    throw UnimplementedError();
  }

  @override
  Future<List<VideoPost>> getTrendingVideosByPage(int page) async {
    await Future.delayed(const Duration(seconds: 2));

    final List<VideoPost> newVideos = videoPosts
        .map((video) => LocalVideoModel.fromJsonMap(video).toVideoPostEntity())
        .toList();

    return newVideos;
  }
}
