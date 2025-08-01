import 'package:flutter/material.dart';
import 'package:flutter_app_01/pages/msg_deatail_page.dart';


class MessagePage extends StatefulWidget {
  const MessagePage({super.key});
  static const  String title = "消息";
  @override
  State<MessagePage> createState() => _MessagePageState();
}

class _MessagePageState extends State<MessagePage> {



  @override
  Widget build(BuildContext context) {
    return  Center(child: 
       ElevatedButton(onPressed:(){
         Navigator.pushNamed(context, "/message-detail",arguments: { "id": "456"});
        // Navigator.push(context, MaterialPageRoute(builder: (context) => const MessageDetailPage(id:'123')));
       }, 
       child:  Text("跳转到消息详情"))
    );
  }
}