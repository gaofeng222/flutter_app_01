import 'package:flutter/material.dart';

void main() =>  runApp(const MyWidget());

class MyWidget  extends StatelessWidget {
  const MyWidget();

  getList(){
    return List.generate(10, (index) => Container(
      width: 100,
      height: 100,
      color: Colors.red,
      alignment: Alignment.center,
      child: Text('$index'),
    ) );
  }
  
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return MaterialApp(
      
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Flutter Demo'),
        ),
        body: Container(
          width: double.infinity,
          height: double.infinity,
          color: Colors.amber,
          child: Stack(
            
            children: [
               Container(
                width: 100,
                height: 100,
                 color: Colors.blue,
               ),
               Positioned(
                  left:10,
                  top: 10,
                  child: Container(
                  width: 50,
                  height: 50,
                  color: Colors.green,

               )),
               Positioned(
                  right:10,
                  top: 10,
                  child: Container(
                  width: 50,
                  height: 50,
                  color: Colors.red,

               )),
               Positioned(
                  bottom:10,
                  right: 10,
                  child: Container(
                  width: 50,
                  height: 50,
                  color: Colors.red,

               )),
               Positioned(
                  bottom:10,
                  left: 10,
                  child: Container(
                  width: 50,
                  height: 50,
                  color: Colors.red,

               ))
            ]
          ),
        ),
      )
    );
  }
}

