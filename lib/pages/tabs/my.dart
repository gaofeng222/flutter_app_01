import 'package:flutter/material.dart';

class UserCerterPage extends StatefulWidget {
  const UserCerterPage({super.key});
  static const  String title = "个人中心";
  @override
  State<UserCerterPage> createState() => _UserCerterPageState();
}

class _UserCerterPageState extends State<UserCerterPage> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        // color: Colors.red
      ),
      child: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text("个人中心"),
            ElevatedButton(onPressed: (){
              Navigator.pushNamed(context, "/login");
            }, child: Text("跳转到登录页面"))
          ],
        ),
      ),
    );
  }
}