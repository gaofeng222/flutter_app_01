import 'package:flutter/material.dart';
import 'package:flutter_app_01/components/messageItem.dart';


class MyWidget extends StatelessWidget {
  const MyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title:"个人中心",
      home:  MessagePage()
    );
  }
}

class MessagePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        title: Text('消息'),
      ),
      body: ListView(
        children: [
            MessageItem("https://mediabluk.cnr.cn/record/img/cnr/CNRCDP/2025/0611/c6064a60e8144ad08d73c307a3ad4cb310.jpg", "特朗普", "拜登今天肯定拉在裤裆里啦"),
            MessageItem("https://inews.gtimg.com/news_bt/OZ0f5d9x5_e0igN-i2G_2e6Ox_E_7thdxDIoKBIoB5Qg0AA/641", "普京", "你怎么知道的"),
            MessageItem("https://q2.itc.cn/q_70/images01/20250314/dccf151053854d9da69d1643615db446.jpeg", "拜登", "胡说，不是今天"),
        ]
      )
    );
  }
}