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
        appBar: AppBar(title: Text('Images 组件'), centerTitle: true),
        body: Container(
          height: double.infinity,
          width: double.infinity,
          color: const Color.fromARGB(255, 196, 173, 181),
          child: SafeArea(
            child: Container(
              width: 200,
              height: 200,
              child: Image.network(
                "https://q6.itc.cn/images01/20250910/8a96ce24a3374572abc56a281520165f.jpeg",
                width: 200,
                height: 200,
                // fit: BoxFit.fill,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
