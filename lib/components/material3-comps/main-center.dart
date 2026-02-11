import 'package:flutter/material.dart';

void main() => runApp(const MyWidgetHello());

class MyWidgetHello extends StatefulWidget {
  const MyWidgetHello({super.key});

  @override
  State<MyWidgetHello> createState() {
    return _MyWidgetHelloState();
  }
}

class _MyWidgetHelloState extends State<MyWidgetHello> {
  int count = 0;

  _decrementCount() {
    setState(() {
      count--;
    });
  }

  _incrementCount() {
    setState(() {
      count++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Center(
          child: Container(
            width: 100,
            height: 100,
            color: Colors.pink,
            // alignment: Alignment.center,
            child: Center(
              child: Text(
                "Hello World",
                style: TextStyle(fontSize: 14, color: Colors.white),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
