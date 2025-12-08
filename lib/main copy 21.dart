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
        body: GridView.count(
          scrollDirection: Axis.horizontal,
          padding: EdgeInsets.all(10),
          crossAxisCount: 2, 
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          children: List.generate(100, (index){
           return Container(
            alignment: Alignment.center,
            decoration: BoxDecoration(
                color: Colors.red,
            ),
             child: Text('$index',style: TextStyle(color: Colors.white),),
           );
        })),
      )
    );
  }
}


