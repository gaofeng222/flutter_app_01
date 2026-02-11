import 'package:flutter/material.dart';

import '../../pojo/user.dart';

// 对外的类中接受父组件传递的user对象，内部使用widget.user来访问
class ChildWithState extends StatefulWidget {
  const ChildWithState(this.user, {super.key});
  final User user;

  @override
  State<ChildWithState> createState() => _ChildWithStateState();
}

class _ChildWithStateState extends State<ChildWithState> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      width: double.infinity,
      color: Colors.white60,
      margin: EdgeInsets.all(10),
      child: Center(child: Text('子组件 ${widget.user.name} ${widget.user.age}')),
    );
  }
}
