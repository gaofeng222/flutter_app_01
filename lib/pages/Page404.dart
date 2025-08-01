import 'package:flutter/material.dart';

class Page404 extends StatelessWidget {
  const Page404({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white
      ),
      child: Center(child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text('404', style: TextStyle(
            fontSize: 50.0,
            color: Colors.grey,
            decoration: TextDecoration.none
          ),),
          ElevatedButton(onPressed: (){
            Navigator.pop(context);
          }, child: Text('返回上一页'))
        ],
      ),)
    );
  }
}