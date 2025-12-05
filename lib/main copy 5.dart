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
         body: Center(
           child: Container(
             child: Center(
               child: Text('Hello World', style: TextStyle(fontSize: 14.0, color: Colors.white)),
             ),
             width: 100.0,
             height: 100.0,
            //  color: Colors.red,
            decoration: BoxDecoration(
               color: Colors.green,
               border: Border.all(
                 color: Colors.lightGreen,
                 width: 1.0,
               ),
               borderRadius: BorderRadius.circular(10.0),
             ),
),
           ),
         )
       );
  }
}

