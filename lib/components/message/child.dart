import 'package:flutter/material.dart';
import 'package:flutter_app_01/pojo/user.dart';

class Child extends StatelessWidget {
  const Child(this.user, {super.key});
  final User user;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      width: double.infinity,
      color: Colors.white60,
      margin: EdgeInsets.all(10),
      child: Center(child: Text('子组件 ${user.name} ${user.age}')),
    );
  }
}
