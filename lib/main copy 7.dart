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
          decoration: BoxDecoration(color: Colors.red),
          child: Padding(
            // padding: EdgeInsets.only(top: 10.0,bottom: 40.0,left:10.0,right: 10.0),
            padding: const EdgeInsets.symmetric(vertical: 10.0,horizontal: 60.0),

            child: Container(
              color:Colors.blue,
              child: Center(
                 child: const Text('Hello World',style: TextStyle(color: Colors.white),),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

