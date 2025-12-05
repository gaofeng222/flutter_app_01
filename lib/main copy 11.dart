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
            child: Flex(direction: Axis.vertical,
                children: [
                  Container(
                     height: 50,
                     color: Colors.blue,
                  ),
                  Expanded(
                    child: Container(
                      color: Colors.red,
                    ),
                  ),
                  Container(
                    height: 80,
                    color: Colors.green,
                  )
                ]
            )
          )
        ),
    );
  }
}

