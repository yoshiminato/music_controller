import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:youtube_api/youtube_api.dart';

import 'package:music_controller/models/search_state.dart';
import 'package:music_controller/providers/search_state.dart';
import 'package:music_controller/services/youtube.dart';

import 'package:music_controller/providers/player.dart';

class SearchScreen extends HookConsumerWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final String? apiKey      = dotenv.maybeGet('YOUTUBE_API_KEY');
    final searchState         = ref.watch(searchStateNotifierProvider);
    final searchStateNotifier = ref.read(searchStateNotifierProvider.notifier);

    if (apiKey == null || apiKey.isEmpty) {
      // APIキーがない場合のエラーメッセージを表示
      return const Center(
        child: Text(
          'APIキーが設定されていません。\n.envファイルにYOUTUBE_API_KEYを追加してください。',
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.red, fontSize: 16),
        ),
      );
    }

    final YoutubeAPI youtubeAPI = YoutubeAPI(apiKey);

    final youtubeService = YoutubeService(ytAPI: youtubeAPI);

    final controller = useTextEditingController();
    

    final seachTextField = TextField(
      controller: controller,
      decoration: InputDecoration(
        hintText: "Search",
        prefixIcon: const Icon(Icons.search),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.0),
          borderSide: BorderSide.none,
        ),
        filled: true,
        fillColor: Colors.grey[200],
      ),
      onSubmitted: (value) {
        searchStateNotifier.updateState(SearchLifecycle.pending, value, null);
        youtubeService.search(value).then((results) {
          searchStateNotifier.updateState(SearchLifecycle.success, value, results);
          
        }).catchError((error) {
          searchStateNotifier.updateState(SearchLifecycle.error, value, null);
        });
      },
    );

    final list = ListView.builder(
      itemCount: searchState.results.length,
      itemBuilder: (context, index) {
        return ListTile(
          leading: Image.network(searchState.results[index].thumbnailUrl),
          title: Text(searchState.results[index].title),
          subtitle: Text(searchState.results[index].channelTitle),
          onTap: () async{
            final videoId = searchState.results[index].id;
            final streamUrl = await youtubeService.getStreamUrl(videoId!);

            // 3. プレイヤーにURLをセットして再生
            final player = ref.read(audioPlayerProvider);
            await player.setUrl(streamUrl);
            player.play();
          }
        );
      },
    );

    Widget content;

    switch (searchState.lifecycle) {
      case SearchLifecycle.none:
        content =  const Center(child: Text("Enter a search query"));
        break;
      case SearchLifecycle.pending:
        content = const Center(child: CircularProgressIndicator());
        break;
      case SearchLifecycle.success:
        content = Expanded(child: list);
        break;
      case SearchLifecycle.error:
        content = const Center(child: Text("Error occurred during search"));
        break;
    }
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: seachTextField,
        ),
        content
      ],
    );
  }
}