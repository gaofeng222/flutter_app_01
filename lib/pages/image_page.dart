import 'package:flutter/material.dart';

class ImagePage extends StatelessWidget {
  const ImagePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('图片'),
      ),
      body: Center(
        child: Container(
          width: 300,
          height: 300,
          padding: EdgeInsets.all(10.0),
          decoration: BoxDecoration(
            color:Colors.blue,
            borderRadius: BorderRadius.circular(200),
            border: Border.all(color: Colors.black,width: 1.0),
            image: DecorationImage(
              image: AssetImage('assets/images/demo.png'),
              fit: BoxFit.cover
            )
          ),
          // child: Image.network('https://picsum.photos/250?image=9',fit: BoxFit.cover,),
        ),
        ),
    );
  }
}