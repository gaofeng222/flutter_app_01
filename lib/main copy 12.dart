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
          height: double.infinity,
          width: double.infinity,
          color: Colors.amber,
          child: Wrap(
             spacing: 10,
             runSpacing: 10,
             children: getList(),
            //  alignment: WrapAlignment.center,
             crossAxisAlignment: WrapCrossAlignment.center,

          ),
        )
        ),
    );
  }
}

