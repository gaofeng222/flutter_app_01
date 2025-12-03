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

  void toggleFavorite() {
    if (favorites.contains(current)) {
      favorites.remove(current);
    } else {
      favorites.add(current);
    }
    notifyListeners();
  }
}


class MyHomePage extends StatefulWidget {

  @override
  State<MyHomePage> createState() => _MyHomePageState();

}

class _MyHomePageState extends State<MyHomePage> {

  var selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    Widget page;
    switch (selectedIndex) {
      case 0:
        page = GeneratorPage();
        break;
      case 1:
        page = FavoritesPage();
        break;
      default:
        throw UnimplementedError('no widget for $selectedIndex');
    }
    return Scaffold(
      appBar: AppBar(
        title: Text("Namer App"),
      ),
      body: Row(
        children: [
          SafeArea(
            child:  NavigationRail(
              extended: true,
              destinations: [
                NavigationRailDestination(
                  icon: Icon(Icons.home),
                  label: Text('Home'),
                ),
                NavigationRailDestination(
                  icon: Icon(Icons.favorite),
                  label: Text('Favorites'),
                ),
              ], 
              selectedIndex: selectedIndex,
              onDestinationSelected: (value){
                print("value: $value");
                setState(() {
                  selectedIndex = value;
                });
              },
            ) 
          ),
          Expanded(
            child: Container(
              color: Theme.of(context).colorScheme.primaryContainer,
              child: page,
            )
          )
        ]
      )
    );
  }
}

class GeneratorPage extends StatelessWidget {
  @override
   Widget build(BuildContext context) {
    var appState = context.watch<MyModel>();
    var pair = appState.current;
    return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children : [
            BigCard(pair: pair),
            SizedBox(height: 10.0),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                ElevatedButton.icon(
                  onPressed: appState.toggleFavorite,
                  icon: Icon(appState.favorites.contains(pair) ? Icons.favorite : Icons.favorite_border_outlined),
                  label: Text("Like"),
                ),
                SizedBox(width: 10.0),
                ElevatedButton(onPressed: appState.onPressed, child: Text("next")),
              ],
            )
          ]
        ),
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


class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    var appState = context.watch<MyModel>();
    if (appState.favorites.isEmpty) {
      return Center(
        child: Text('No favorites yet.'),
      );
    }
    return ListView(
      children: [
        Padding(
          padding: const EdgeInsets.all(20.0),
          child: Text('You have '
              '${appState.favorites.length} favorites:'),
        ),
        for (var pair in appState.favorites)
          ListTile(
            leading: Icon(Icons.favorite),
            title: Text(pair.asPascalCase),
          )
      ],
    );
  }
}