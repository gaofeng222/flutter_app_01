import 'package:flutter/material.dart';
import 'package:flutter_app_01/components/event-comp.dart';

void main() =>  runApp(const MyWidget());

class MyWidget  extends StatefulWidget {
  const MyWidget();

  @override
  State<MyWidget> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyWidget> {
  int count = 0;

  void decrement(int index){
    print(index);
    count -= index;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return MaterialApp(
      
      home: Scaffold(
        body: Container(
          width: double.infinity,
          height: double.infinity,
          alignment: Alignment.center,
          child: Center(
             child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                 Row(
                   mainAxisAlignment: MainAxisAlignment.center,
                   children: [
                    TextButton(onPressed: (){
                      setState(() {
                        count++;
                      });
                      print(count);
                    },child: Text("增加"),),
                    Text("$count"),
                    TextButton(onPressed: (){
                       setState(() {
                         count--;
                       });
                       print(count);
                    },child: Text("减少"),),
                   ]
                 ),
                 ChildComp(index:count,changeParentState:decrement)
              ]
             )
          )
          ),
      )
    );
  }
}


