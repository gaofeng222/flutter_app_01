import 'package:flutter/material.dart';

void main() =>  runApp(const MyWidget());

class MyWidget extends StatelessWidget {
  const MyWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
     return MaterialApp(
        theme: ThemeData(scaffoldBackgroundColor: Colors.blue),
        
        home: Scaffold(
          appBar: AppBar(
            title: Text('Flutter Demo'),
            actions: [
              IconButton(
                icon: Icon(Icons.settings),
                onPressed: () {},
              ),
            ],
            elevation: 10.0,
            leading: IconButton(
              icon: Icon(Icons.menu),
              onPressed: () {},
            ),
            // 居中显示
            centerTitle: true,
          ),
          body: Center(
            child: Text('Hello World', style: TextStyle(fontSize: 30.0, color: Colors.white)),
          )
      ));
  }
}