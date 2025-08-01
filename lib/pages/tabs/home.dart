import 'package:flutter/material.dart';

class HomepPage extends StatefulWidget {
  const HomepPage({super.key});
  static const  String title = "首页";
  @override
  State<HomepPage> createState() => _HomepPageState();
}

class _HomepPageState extends State<HomepPage> {
  @override
  Widget build(BuildContext context) {
    return const Center(child: Text('首页'));
  }
}