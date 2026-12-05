import 'package:flutter_essentials/domain/datasources/video_post_datasource.dart';
import 'package:flutter_essentials/domain/entities/video_post.dart';
import 'package:flutter_essentials/domain/repositories/video_post_repository.dart';

class VideoPostRepositoryImpl implements VideoPostRepository {
  final VideoPostDatasource videoPostDatasource;

  VideoPostRepositoryImpl({
    required this.videoPostDatasource
  });

  @override
  Future<List<VideoPost>> getFavoriteVideosByPage(String userId) {
    throw UnimplementedError();
  }

  @override
  Future<List<VideoPost>> getTrendingVideosByPage(int page) {
    return videoPostDatasource.getTrendingVideosByPage(page);
  }
}