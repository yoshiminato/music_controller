import 'package:youtube_api/youtube_api.dart';

class YoutubeService {
  final YoutubeAPI ytAPI;
  YoutubeService({required this.ytAPI});

  Future<List<YouTubeVideo>?> search(String query) async {
    try {
      List<YouTubeVideo> videos = await ytAPI.search(query);
      return videos;
    } catch (e) {
      return null;
    }
  }
}