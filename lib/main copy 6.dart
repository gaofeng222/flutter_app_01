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
           color: Colors.green,
           child: Align(
            alignment: Alignment.topCenter,
            child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.star, size: 100.0,color: Colors.amber),
                ],
            ),
          )
         ),
         )
       );
  }
}

