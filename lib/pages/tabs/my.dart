import 'package:flutter/material.dart';
import 'package:flutter_app_01/pages/mock/Album.dart';
import 'package:flutter_app_01/utils/request.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserCerterPage extends StatefulWidget {
  const UserCerterPage({super.key});
  static const  String title = "个人中心";
  @override
  State<UserCerterPage> createState() => _UserCerterPageState();
}

class _UserCerterPageState extends State<UserCerterPage> {

  late Future<Album> futureAlbum;

  Album album = Album(userId: 0, id: 0, title: '');

  @override
  void initState(){ 
    super.initState();
    futureAlbum =  fetchAlbum();
    futureAlbum.then((value) => setState(() {
      album = value;
    }));

    _setCounter();
  }


  int _counter = 0;

  Future<void> _loadCounter() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _counter = prefs.getInt('counter') ?? 0;
    });
  }


  Future<void> _setCounter() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _counter = prefs.getInt('counter') ?? 0;
    });
  }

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
          ListTile(
            leading: Icon(Icons.exit_to_app),
            title: Text(album.title),
          ),
          ListTile(
            leading: Icon(Icons.exit_to_app),
            title: Text(_counter.toString()),
          ),
        ],
      )
    );
  }
}