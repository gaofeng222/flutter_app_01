import 'package:flutter/material.dart';
import 'package:flutter_app_01/components/event-comp.dart';

void main() =>  runApp(const MyWidget());

class MyWidget  extends StatefulWidget {
  const MyWidget();

  @override
  State<MyWidget> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyWidget> {
  final _scrollController = ScrollController();
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return MaterialApp(
      
      home: Scaffold(
        appBar: AppBar(
          title: Text('下拉列表'),
        ),
        body: Stack(
           children: [
              SingleChildScrollView(
                controller: _scrollController,
                child: Column(
                    children: List.generate(100, (index){
                      return Container(
                          width: double.infinity,
                          alignment: Alignment.center,
                          margin: EdgeInsets.only(bottom: 10),
                          height: 60,
                          color:Colors.blue,
                          child: Text("我是第${index+1}个",style: TextStyle(color: Colors.white),)
                        );
                    })
                  ),
              ),
              Positioned(
                right: 10,
                top: 10,
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      _scrollController.animateTo(_scrollController.position.maxScrollExtent, duration: Duration(milliseconds: 500), curve: Curves.ease);
                    });
                  },
                  child: Container(
                    alignment: Alignment.center,
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(40)
                    ),
                    child: Text("去底部",style: TextStyle(color: Colors.white),),
                )
              )),
              Positioned(
                right: 10,
                bottom: 10,
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      _scrollController.animateTo(_scrollController.position.minScrollExtent, duration: Duration(milliseconds: 500), curve: Curves.ease);
                    });
                  },
                  child: Container(
                    alignment: Alignment.center,
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(40)
                    ),
                    child: Text("去顶部",style: TextStyle(color: Colors.white),),
                )
              )),
           ],
        )
      )
    );
  }
}


