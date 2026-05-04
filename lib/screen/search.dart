import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class SearchScreen extends HookWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final String? apiKey = dotenv.get('YOUTUBE_API_KEY');

    final seachTextField = TextField(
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
    );

    final list = ListView.builder(
      itemCount: 20,
      itemBuilder: (context, index) {
        return ListTile(
          leading: const Icon(Icons.music_note),
          title: Text("Song $index"),
          subtitle: Text("Artist $index"),
        );
      },
    );

    final column = Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: seachTextField,
        ),
        Text("API Key: $apiKey"),
        Expanded(child: list),
      ],
    );

    return  Center(
      child: column,
    );
  }
}