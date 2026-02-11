import 'package:flutter/material.dart';
import 'package:flutter_app_01/components/material3-comps/FloatingActionButton/FloatingActionButtonExample.dart';
import 'package:flutter_app_01/components/material3-comps/IconButton/IconButtonExample.dart';
import 'package:flutter_app_01/components/material3-comps/button/ButtonTypesExample.dart';
import 'package:flutter_app_01/components/material3-comps/button/ButtonTypesGroup.dart';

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
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.blueGrey,
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(foregroundColor: Colors.green),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(foregroundColor: Colors.red),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(foregroundColor: Colors.pink),
        ),
      ),
      home: Scaffold(
        appBar: AppBar(
          title: Text(
            'Material 3 按钮类型示例',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
          leading: IconButton(
            icon: Icon(Icons.arrow_back_ios),
            onPressed: () {},
          ),
          // backgroundColor: Colors.pink,
        ),
        // body: const Scaffold(body: ButtonTypesExample()),
        // body: const Scaffold(body: FloatingActionButtonExample()),
        body: const Scaffold(body: IconButtonExample()),
      ),
    );
  }
}
