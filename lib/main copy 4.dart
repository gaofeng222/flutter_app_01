import 'package:flutter/material.dart';

void main() =>  runApp(const MyWidget());

class MyWidget extends StatefulWidget {
  const MyWidget();

  @override
  State<MyWidget> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyWidget> {
  var  nowIndex = 0;
  @override
  Widget build(BuildContext context) {
    Widget page;
    if(nowIndex == 0){
       page  = HomePage(nowIndex:nowIndex);
    }else {
       page  = SettingPage(nowIndex:nowIndex);
    }
    // TODO: implement build
    return MaterialApp(
      theme: ThemeData(scaffoldBackgroundColor: Colors.blue),
      home: Scaffold(
        appBar: AppBar(
          title: const Text('头部区域'),
          centerTitle: true,
        ),
        body: Container(
           alignment: Alignment.center,
           child: page,
        ),
        floatingActionButton: FloatingActionButton(
          child: Icon(Icons.add),
          onPressed: () {
            print('点击了按钮');
          },
        ),
        bottomNavigationBar: BottomNavigationBar(
            currentIndex: nowIndex,
            onTap: (index) {
              print(index);
              setState(() {
                nowIndex = index;
              });
            },
            selectedItemColor: Colors.cyanAccent,
            items: [
              BottomNavigationBarItem(
                icon: Icon(Icons.home),
                label: "首页"
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.settings),
                label: "设置"
              ),
            ],
        ),
      ),
    );
  }
}


class HomePage extends StatelessWidget {
  final int? nowIndex;
  const HomePage({ Key? key, this.nowIndex}) : super(key: key);

  @override
  Widget build(BuildContext context){
    return Container(
      child: Text('首页$nowIndex',style: TextStyle(fontSize: 30, color: Colors.white)),
    );
  }
}

class SettingPage extends StatelessWidget {
final int? nowIndex;
const SettingPage({ Key? key, this.nowIndex }) : super(key: key);

  @override
  Widget build(BuildContext context){
    return Container(
      child: Text('设置$nowIndex',style: TextStyle(fontSize: 30, color: Colors.white)),
    );
  }
}