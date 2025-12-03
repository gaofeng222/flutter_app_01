import 'package:english_words/english_words.dart';
import 'package:flutter/material.dart';
import "package:provider/provider.dart";

void main() =>  runApp(const MyWidget());
class MyWidget extends StatelessWidget {
  const MyWidget({super.key});

  @override
  Widget build(BuildContext context) {
      return ChangeNotifierProvider(
        create: (context) => MyModel(),
        child: MaterialApp(
          title:"Namer app",
          home: MyHomePage(),
        ),
      );
  }
}

class MyModel extends ChangeNotifier { 
  var current = WordPair.random();
  void onPressed() {
    print(" has pressed。。。");
    current = WordPair.random();
    notifyListeners();
  }

  var favorites = <WordPair>[];

  void toggelFavorite() {
    if (favorites.contains(current)) {
      favorites.remove(current);
    } else {
      favorites.add(current);
    }
    notifyListeners();
  }
}


class MyHomePage extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    var appState = context.watch<MyModel>();
    var pair = appState.current;
    return Scaffold(
      appBar: AppBar(
        title: Text("Namer App"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children : [
            BigCard(pair: pair),
            SizedBox(height: 10.0),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                ElevatedButton.icon(
                  onPressed: appState.toggelFavorite,
                  icon: Icon(appState.favorites.contains(pair) ? Icons.favorite : Icons.favorite_border_outlined),
                  label: Text("Like"),
                ),
                SizedBox(width: 10.0),
                ElevatedButton(onPressed: appState.onPressed, child: Text("next")),
              ],
            )
          ]
        ),
      )
    );
  }
}

class BigCard extends StatelessWidget {
  const BigCard({
    super.key,
    required this.pair,
  });

  final WordPair pair;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.textTheme.displayMedium!.copyWith(
      color: theme.colorScheme.onPrimary,
      fontSize: 50.0,
      fontWeight: FontWeight.bold,
      letterSpacing: 1.0
    );
    return Card(
      color: theme.colorScheme.primaryContainer,
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Text(pair.asPascalCase, style: style),
      ),
    );
  }
}