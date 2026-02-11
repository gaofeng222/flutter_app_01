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
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Container(
          color: Colors.pink,
          child: Align(
            // widthFactor: 1,
            heightFactor: 8,
            alignment: Alignment.bottomRight,
            child: Icon(Icons.star, size: 60, color: Colors.amber),
          ),
        ),
      ),
    );
  }
}
