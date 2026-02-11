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
          color: const Color.fromARGB(255, 196, 173, 181),
          child: SafeArea(
            child: Container(
              width: double.infinity,
              child: Flex(
                direction: Axis.vertical,
                children: [
                  Text('Stack 垂直布局'),
                  Expanded(
                    child: Container(
                      color: Colors.purple,
                      width: double.infinity,
                      child: Stack(
                        children: [
                          Positioned(
                            right: 0,
                            top: 0,
                            child: Container(
                              width: 100,
                              height: 100,
                              color: Colors.amber,
                            ),
                          ),
                          Positioned(
                            left: 0,
                            bottom: 0,
                            child: Container(
                              width: 100,
                              height: 100,
                              color: Colors.red,
                            ),
                          ),
                          Container(
                            width: 100,
                            height: 100,
                            color: Colors.indigo,
                          ),
                          Container(
                            width: 100,
                            height: 100,
                            color: Colors.blue,
                          ),
                          Positioned(
                            right: 0,
                            bottom: 0,
                            child: Container(
                              width: 100,
                              height: 100,
                              color: const Color.fromARGB(255, 33, 243, 96),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Text('Stack 垂直布局2222'),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
