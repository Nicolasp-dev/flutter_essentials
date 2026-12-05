import 'package:flutter_essentials/domain/entities/video_post.dart';

abstract class VideoPostDatasource {
  Future<List<VideoPost>> getTrendingVideosByPage (int page);
  Future<List<VideoPost>> getFavoriteVideosByPage (String userId);
}