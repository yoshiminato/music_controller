import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'package:music_controller/providers/home_content.dart';

import 'search.dart';
import 'library.dart';
import 'play.dart';


class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final content = ref.watch(homeContentTypeNotifierProvider);
    final contentNotifier = ref.read(homeContentTypeNotifierProvider.notifier);

    // final drawer = Drawer(
    //   backgroundColor: const Color.fromARGB(255, 248, 240, 238),
    //   child: SideMenuWidget(),
    // );

    final screens = [
      SearchScreen(),
      LibraryScreen(),
      PlayScreen(),
    ];

    final _searchItem = BottomNavigationBarItem(
      icon: const Icon(Icons.search),
      label: "search",
    );

    final _libraryItem = BottomNavigationBarItem(
      icon: const Icon(Icons.library_music),
      label: "library",
    );

    final _playItem = BottomNavigationBarItem(
      icon: const Icon(Icons.play_arrow),
      label: "play",
    );

    return Scaffold(
      appBar: AppBar(
        centerTitle: true, // ← これを追加
        title: Text("music controller"),
      ),
      body: screens[content.index],
      // drawer: drawer,
      bottomNavigationBar: Theme(
        data: Theme.of(context).copyWith(
          splashColor: const Color.fromARGB(48, 255, 187, 119),
          highlightColor: const Color.fromARGB(96, 246, 162, 129),
        ),
        child: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          currentIndex: content.index,
          onTap: (idx) => contentNotifier.updateByIndex(idx),
          items: [_searchItem, _libraryItem, _playItem],
          // ButtonNavigationBarのスタイル
          selectedIconTheme: const IconThemeData(size: 33),
          unselectedIconTheme: const IconThemeData(size: 22),
          selectedItemColor: Colors.orange,
          unselectedItemColor: const Color.fromARGB(255, 234, 180, 126),
          selectedLabelStyle: TextStyle(
            color: const Color.fromARGB(255, 233, 140, 0),
          ), // ラベルのスタイル
          unselectedLabelStyle: TextStyle(
            color: const Color.fromARGB(255, 233, 187, 119),
          ),
        ),
      ),
    );
  }
}
