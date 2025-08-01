import 'package:flutter/material.dart';
// import 'package:flutter_app_01/pages/container_page.dart';
import 'package:flutter_app_01/pages/image_page.dart';

void main() =>  runApp(const MyWidget());
class MyWidget extends StatelessWidget {
  const MyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // debugShowCheckedModeBanner:false,
      // title:"个人中心",
      // home: ContainerPage(),
      home:ImagePage()
      );
  }
}
