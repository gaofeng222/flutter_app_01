import 'package:flutter/material.dart';

class DetailPage extends StatefulWidget {
  final int? index;
  const DetailPage({ Key? key, this.index }) : super(key: key);

  @override
  _DetailPageState createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  // // 获取传递的参数
  // int? index;
  // @override
  // void initState() {
  //   super.initState();
  //   index = widget.index;
  // }
  // 从arguments中获取参数
  int? index;
  @override
  void initState() {
    super.initState();
   
    Future.microtask(() {
       if(ModalRoute.of(context) != null){
          print("ModalRoute.of(context) is not null");
          Map<String,dynamic> map = ModalRoute.of(context)!.settings.arguments as Map<String ,dynamic>;
          print(map);
          index = map['id'];
          setState(() {});
        }else {
          print("ModalRoute.of(context) is null");
        }
    });
  }

  
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: Text("Detail Page")),
      body: Center(
        child: Text("Detail Page $index"),
      ),
    );
  }
}