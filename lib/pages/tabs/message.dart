import 'package:flutter/material.dart';
import 'package:flutter_app_01/store/index.dart';
import 'package:get/get.dart';


class MessagePage extends StatefulWidget {
  const MessagePage({super.key});
  static const  String title = "消息";
  @override
  State<MessagePage> createState() => _MessagePageState();
}

class _MessagePageState extends State<MessagePage> {

  final CounterController c = Get.put(CounterController());

  @override
  Widget build(BuildContext context) {
    return  Center(child:  Column(
         children: [
            Obx(() => Text("Clicks: ${c.count}")),
            ElevatedButton(onPressed:(){
                // Navigator.pushNamed(context, "/message-detail",arguments: { "id": "456"});
                c.increment();
                print(c.count);
              },
              // Navigator.push(context, MaterialPageRoute(builder: (context) => const MessageDetailPage(id:'123')));
              child: Text('添加到购物车'),
            ), 
         ],
       )
    );
  }
}