import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:music_controller/models/home_content_type.dart';

part 'home_content.g.dart';

@riverpod
class HomeContentTypeNotifier extends _$HomeContentTypeNotifier {
  @override
  HomeContentType build() {
    return HomeContentType.search; // 初期値はsearchに設定
  }

  void updateByIndex(int index) {
    state = HomeContentType.values[index];
  }
}