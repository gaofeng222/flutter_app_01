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
  bool _visible = false;
  bool _obscureText = true;
  void _changeVisible() {
    setState(() {
      _visible = !_visible;
      _obscureText = !_obscureText;
    });
  }

  ScrollController _scrollController = ScrollController(); // 滚动控制器

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text('SingleChildScrollView 滚动顶部底部'),
          centerTitle: true,
        ),
        body: Container(
          height: double.infinity,
          width: double.infinity,
          color: const Color.fromARGB(255, 196, 173, 181),
          child: SafeArea(
            child: ListView.separated(
              itemBuilder: (context, index) => Container(
                height: 40,
                width: double.infinity,
                color: Colors.white60,
                margin: EdgeInsets.all(10),
                child: Center(child: Text('Item $index')),
              ),
              separatorBuilder: (context, index) => Container(
                height: 10,
                width: double.infinity,
                color: Colors.red,
                margin: EdgeInsets.symmetric(horizontal: 10),
              ),
              itemCount: 100,
            ),
          ),
        ),
      ),
    );
  }
}
