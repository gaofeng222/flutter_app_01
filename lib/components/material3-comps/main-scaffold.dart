import 'package:flutter/material.dart';

void main() => runApp(const MyWidget());

class MyWidget extends StatefulWidget {
  const MyWidget({Key? key}) : super(key: key);

  State<MyWidget> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyWidget> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "我的第一个商城app",
      home: Scaffold(
        appBar: AppBar(
          title: Text(
            'Scaffold 示例',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
          // backgroundColor: Colors.pink,
        ),
        body: Container(child: const Center(child: Text("中间部分"))),
        bottomNavigationBar: Container(
          height: 80,
          color: Colors.pink,
          child: Center(child: Text("底部导航栏")),
        ),
      ),
    );
  }
}
