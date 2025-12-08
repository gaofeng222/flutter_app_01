import 'package:flutter/material.dart';
import 'package:flutter_app_01/pages/detailPage.dart';
import 'package:get/get_navigation/get_navigation.dart';

void main() =>  runApp(const MyWidget());

class MyWidget  extends StatefulWidget {
  const MyWidget();

  @override
  State<MyWidget> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyWidget> {
  
  TextEditingController _phoneController = TextEditingController();
  TextEditingController _passwordController = TextEditingController();
  
  bool _isShowPass = true;


  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return MaterialApp(
      initialRoute: "/",
      routes: {
        "/list" : (context) => ListPage(),
        '/detail': (context) => DetailPage(),
      },
      home: Scaffold(
        body: Container(
          width: double.infinity,
          height: double.infinity,
          alignment: Alignment.center,
          child: ListPage()
          ),
      )
    );
  }
}

class ListPage extends StatefulWidget {
  const ListPage({ Key? key }) : super(key: key);

  @override
  _ListPageState createState() => _ListPageState();
}

class _ListPageState extends State<ListPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
         title: const Text('列表页'),
      ),
      body: ListView.builder(
        itemCount: 100,
        itemBuilder: (BuildContext context, int index) {
          return GestureDetector(
            onTap: (){
               print("点击了第 $index 条数据");
              //  Navigator.push(context, MaterialPageRoute(builder: (context) => DetailPage(index:index)));
              Navigator.pushNamed(context, '/detail',arguments: {"id":index});
            },
            child: Container(
             color: Colors.blue,
             height: 100,
             alignment: Alignment.center,
             margin: EdgeInsets.only(top: 20),
             child: Text('第 $index 条数据',style: TextStyle(color: Colors.white),),
          )
          );
        },
      ),
    );
  }
}
