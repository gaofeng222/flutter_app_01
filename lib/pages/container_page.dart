import 'package:flutter/material.dart';

class ContainerPage extends StatelessWidget {
  const ContainerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('个人中心'),
      ),
      body: Center(
        child:  Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
           Container(
            width: 200.0,
            height: 200.0,
            alignment: Alignment.bottomLeft,
            padding: EdgeInsets.fromLTRB(10, 0, 0, 10),
            decoration: BoxDecoration(
              color: Colors.red,
              border: Border.all(
                color: Colors.blue,
                width: 1.0,
              ),
              borderRadius: BorderRadius.all(Radius.circular(10.0)),
              gradient: const LinearGradient(	 // 设置背景渐变，会覆盖背景颜色，这里使用的是线性渐变
                colors: [
                  Colors.blue, Colors.green    // 设置渐变颜色
                ]
              ),
              boxShadow: const [                                  // 设置阴影
                BoxShadow(
                  color: Colors.black,
                  blurRadius: 20,           // blurRadius设置的是阴影的模糊半径
                  offset: Offset(4, 4),     // 设置阴影的偏移量，往右下偏移
                )
              ],
            ),
            child: const Text('Hello World',style: TextStyle(color: Colors.white),),
        ),
           Container(
            padding: const EdgeInsets.all(10.0),
            margin: const EdgeInsets.all(20.0),
            decoration: BoxDecoration(
            border: Border.all(color: Colors.black,width: 1.0),
              borderRadius: BorderRadius.all(Radius.circular(10))
            ),
            child: const SizedBox(
              width: 100,
              height: 20,
               child: Center(child: Text('Clicked me'),),
            ),
           )  
        ],)
       )
    );
  }
}