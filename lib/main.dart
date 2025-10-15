import 'package:english_words/english_words.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => MyAppState(),
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ExoGithub App 1',
      debugShowCheckedModeBanner: false,
      home: MyHomePage(),
    );
  }
}

class MyAppState extends ChangeNotifier {
  WordPair _current = WordPair.random();

  WordPair get current => _current;
  set current(WordPair value) {
    _current = value;
    notifyListeners();
  }
}

class MyHomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var appState = context.watch<MyAppState>();

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Mon appli:exogithub'),
            Text(appState.current.asLowerCase),
            ElevatedButton(
              onPressed: () {
                appState.current = WordPair.random();
              },
              child: Text('clique ici'),
            ),
          ],
        ),
      ),
    );
  }
}