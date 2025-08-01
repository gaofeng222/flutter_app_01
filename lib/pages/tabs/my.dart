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
    return const Center(child: Text('个人中心'));
  }
}