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
          alignment: Alignment.center,
          child: Text.rich(
             TextSpan(
                text: 'Hello ', 
                style: TextStyle(
                  color: Colors.red,
                  decoration: TextDecoration.underline,
                  fontSize:40
                ),
                children: [
                  TextSpan(text: 'Flutter',style: TextStyle(color: Colors.blue,fontSize: 40)),
                  TextSpan(text: '!',style: TextStyle(color: Colors.greenAccent,fontSize: 40))

                  ]
                ),
          )
        ),
      )
    );
  }
}

