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
          // child: Image.asset("assets/images/banner1.jpg", width: 100, height: 100,fit: BoxFit.cover,)
          child : Image.network("https://www.baidu.com/img/PCtm_d9c8750bed0b3c7d089fa7d55720d6cf.png", width: 100, height: 100,fit: BoxFit.contain)
        ),
      )
    );
  }
}

