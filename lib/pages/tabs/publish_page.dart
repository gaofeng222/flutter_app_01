import 'package:flutter/material.dart';

/// 主页tab页面
class PublishPage extends StatefulWidget {
  const PublishPage({Key? key});
  static const String title = "发布";
  @override
  State<PublishPage> createState() => _PublishPageState();
}

class _PublishPageState extends State<PublishPage> {
  @override
  Widget build(BuildContext context) {
    return const Center(child: Text("发布"));
  }
}