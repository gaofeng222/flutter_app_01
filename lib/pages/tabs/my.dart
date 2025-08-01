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
      child: ListView(
        children: [
          ListTile(
            leading: Icon(Icons.person),
            title: Text('个人资料'),
            onTap: () => {
              Navigator.pushNamed(context, '/profile')
            },
          ),
          ListTile(
            leading: Icon(Icons.settings),
            title: Text('设置'),
          ),
          ListTile(
            leading: Icon(Icons.unarchive_rounded),
            title: Text('TDdesign ui'),
            onTap: () => {
              Navigator.pushNamed(context, '/design-td')
            },
          ),
          ListTile(
            leading: Icon(Icons.logout),
            title: Text('退出登录'),
          ),
        ],
      )
    );
  }
}