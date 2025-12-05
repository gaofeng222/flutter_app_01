import 'package:flutter/material.dart';

void main() =>  runApp(const MyWidget());

class MyWidget  extends StatelessWidget {
  const MyWidget();
  
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return MaterialApp(
      
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Flutter Demo'),
        ),
        body: Container(
          width: double.infinity,
          decoration: BoxDecoration(color: Colors.amberAccent),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
               Container(
                 width: 100,
                 height: 100,
                 decoration: BoxDecoration(color: Colors.blue),
               ),
                Container(
                 width: 100,
                 height: 100,
                 decoration: BoxDecoration(color: Colors.blue),
                 margin: EdgeInsets.only(top: 20, bottom: 20),
               ),
                Container(
                 width: 100,
                 height: 100,
                 decoration: BoxDecoration(color: Colors.blue),
               )
              ],
            )
          )
        ),
    );
  }
}

