import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:youtube_api/youtube_api.dart';
import 'package:music_controller/models/search_state.dart';
import 'package:music_controller/models/video.dart';

part 'search_state.g.dart';

@Riverpod(keepAlive: true)
class SearchStateNotifier extends _$SearchStateNotifier {
  @override
  SearchState build() {
    return SearchState(
      lifecycle: SearchLifecycle.none,
      query: "",
      results: [],
    );
  }

  void updateLifecycle(SearchLifecycle newState) {
    state = state.copyWith(lifecycle: newState);
  }

  void updateState(SearchLifecycle lifecycle, String query, List<YouTubeVideo>? results) {
    if(lifecycle != SearchLifecycle.success || results == null) {
      state = state.copyWith(lifecycle: lifecycle, query: query, results: []);
      return;
    }
    List<Video> convertedResults = convertYoutubeVideo2Video(results!);
    state = state.copyWith(lifecycle: lifecycle, query: query, results: convertedResults);
  }

  List<Video> convertYoutubeVideo2Video(List<YouTubeVideo> youtubeVideos) {
    return youtubeVideos.map((ytVideo) => Video(
      url: ytVideo.url,
      title: ytVideo.title,
      channelTitle: ytVideo.channelTitle,
      thumbnailUrl: ytVideo.thumbnail.high.url ?? '',
    )).toList();
  }
}

