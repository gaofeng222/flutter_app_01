import 'package:flutter/material.dart';
import 'package:flutter_app_01/components/message/child_with_state.dart';
import 'package:flutter_app_01/components/message/child.dart';

import '../../pojo/user.dart';

void main() => runApp(const MyWidgetHello());

class MyWidgetHello extends StatefulWidget {
  const MyWidgetHello({super.key});

  @override
  State<MyWidgetHello> createState() {
    return _MyWidgetHelloState();
  }
}

class _MyWidgetHelloState extends State<MyWidgetHello> {
  User user = User('宋远桥', 26);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('组件间通信'), centerTitle: true),
        body: Container(
          height: double.infinity,
          width: double.infinity,
          color: const Color.fromARGB(255, 196, 173, 181),
          child: SafeArea(
            child: Container(
              height: double.infinity,
              width: double.infinity,

              color: const Color.fromARGB(255, 255, 255, 255),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('父组件'),
                    FilledButton(
                      onPressed: () {
                        setState(() {
                          user.age++;
                        });
                      },
                      child: Text('点击改变子组件年龄'),
                    ),
                    Child(user),
                    ChildWithState(user),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
