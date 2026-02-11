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
        appBar: AppBar(title: Text('Flex 垂直布局'), centerTitle: true),
        body: Container(
          height: double.infinity,
          width: double.infinity,
          color: Colors.pink,
          child: Flex(
            direction: Axis.vertical,
            children: [
              Container(
                width: double.infinity,
                height: 60,
                color: Colors.green,
              ),
              Expanded(
                child: Container(
                  width: double.infinity,
                  height: 100,
                  color: Colors.blue,
                ),
              ),

              Container(
                width: double.infinity,
                height: 100,
                color: Colors.yellow,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
