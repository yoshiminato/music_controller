import 'package:just_audio/just_audio.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

// アプリ全体で一つのプレイヤーインスタンスを共有
final audioPlayerProvider = Provider<AudioPlayer>((ref) {
  final player = AudioPlayer();
  ref.onDispose(() => player.dispose()); // 破棄時にメモリ解放
  return player;
});