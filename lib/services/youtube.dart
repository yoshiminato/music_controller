import 'package:youtube_api/youtube_api.dart';
import 'package:youtube_explode_dart/youtube_explode_dart.dart';

class YoutubeService {
  final YoutubeAPI ytAPI;
  final YoutubeExplode yt;
  YoutubeService({required this.ytAPI}):yt = YoutubeExplode();

  Future<List<YouTubeVideo>?> search(String query) async {
    try {
      List<YouTubeVideo> videos = await ytAPI.search(
        query,
        type: 'video',
      );
      return videos;
    } catch (e) {
      return null;
    }
  }

  // 動画IDからストリーミングURLを取得するメソッドを追加
  Future<String> getStreamUrl(String videoId) async {
    final manifest = await yt.videos.streams.getManifest(videoId);
    // 音声のみの中で最もビットレートが高いものを取得
    final audioStream = manifest.audioOnly.withHighestBitrate();
    final streamURL = audioStream.url.toString();

    print('Stream URL: $streamURL'); // 取得したストリーミングURLをコンソールに出力
    return streamURL;
  }

  void dispose(){
    yt.close();
  }
}