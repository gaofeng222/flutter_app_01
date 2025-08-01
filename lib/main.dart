import 'package:flutter/material.dart';
import 'package:flutter_app_01/pages/home_page.dart';
import 'package:flutter_app_01/pages/msg_deatail_page.dart';
import 'package:flutter_app_01/pages/tabs/message.dart';

void main() =>  runApp(const MyWidget());
class MyWidget extends StatelessWidget {
  const MyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // debugShowCheckedModeBanner:false,
      theme: ThemeData(
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.blueAccent,
          foregroundColor: Colors.white,
        ),
      ),
      // home:HomePage(),
      initialRoute: '/',
      routes: {
        '/': (context) => const HomePage(),
        '/message': (context) => const MessagePage(),
        '/message-detail': (context) => const MessageDetailPage(id:'456'),

      },
      );
  }
}
