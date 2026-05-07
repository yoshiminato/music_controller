import 'package:music_controller/models/video.dart';

// 検索状態を表す列挙型
enum SearchLifecycle {
  none,    // 初期状態
  pending, // 検索中
  success, // 検索成功
  error,   // 検索失敗
}

class SearchState {
  
  final SearchLifecycle lifecycle;
  final String query;
  final List<MyVideo> results; // 仮にYouTubeVideoのリストで結果を表す

  SearchState({
    required this.lifecycle,
    required this.query,
    required this.results,
  });

  // 初期状態を返すファクトリコンストラクタ
  factory SearchState.initial() {
    return SearchState(
      lifecycle: SearchLifecycle.none,
      query: '',
      results: [],
    );
  }

  // 状態を更新するためのメソッド
  SearchState copyWith({
    SearchLifecycle? lifecycle,
    String? query,
    List<MyVideo>? results,
  }) {
    return SearchState(
      lifecycle: lifecycle ?? this.lifecycle,
      query: query ?? this.query,
      results: results ?? this.results,
    );
  }  
}