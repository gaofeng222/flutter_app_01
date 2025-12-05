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
          height: double.infinity,
          decoration: BoxDecoration(color: Colors.amberAccent),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
               Container(
                 width: 100,
                 height: 100,
                 decoration: BoxDecoration(color: Colors.blue),
               ),
                Container(
                 margin: EdgeInsets.only(left: 20, right: 20),
                 width: 100,
                 height: 100,
                 decoration: BoxDecoration(color: Colors.blue),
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

