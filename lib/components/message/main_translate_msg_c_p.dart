import 'package:flutter/material.dart';
import 'package:flutter_app_01/components/message/child_with_state.dart';
import 'package:flutter_app_01/components/message/child.dart';
import 'package:flutter_app_01/components/message/child_hn_item.dart';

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

  // 10到常见的湘菜名字,不要重复
  List<String> hxNames = [
    '红烧肉',
    '鱼香肉丝',
    '红烧肉',
    '鱼香肉丝',
    '红烧肉',
    '鱼香肉丝',
    '红烧肉',
    '鱼香肉丝',
    '红烧肉',
    '鱼香肉丝',
    '红烧肉111',
  ];

  void _deleteItem(int index) {
    setState(() {
      hxNames.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('子组件传给父组件通信'), centerTitle: true),
        body: Container(
          height: double.infinity,
          width: double.infinity,
          color: const Color.fromARGB(255, 196, 173, 181),
          child: SafeArea(
            child: GridView.count(
              crossAxisCount: 2,
              children: List.generate(
                hxNames.length,
                (index) => ChildHnItem(
                  name: hxNames[index],
                  onDelete: () => _deleteItem(index),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
