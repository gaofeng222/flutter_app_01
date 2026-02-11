import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_app_01/apis/test.dart';
import 'package:flutter_app_01/components/channel_item.dart';
import 'package:flutter_app_01/components/message/child_with_state.dart';
import 'package:flutter_app_01/components/message/child.dart';
import 'package:flutter_app_01/components/message/child_hn_item.dart';
import 'package:flutter_app_01/pojo/channel.dart';
import 'package:flutter_app_01/utils/request.dart';

void main() => runApp(const MyWidgetHello());

class MyWidgetHello extends StatefulWidget {
  const MyWidgetHello({super.key});

  @override
  State<MyWidgetHello> createState() {
    return _MyWidgetHelloState();
  }
}

class _MyWidgetHelloState extends State<MyWidgetHello> {
  List<Channel> channelList = [];
  @override
  void initState() {
    super.initState();
    print("initState");
    initChannels();
  }

  void initChannels() async {
    List<dynamic> channels = await fetchChannels();
    print(channels);
    setState(() {
      channelList = channels
          .map((item) => Channel(item['name'], item['id']))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('Dio请求接口数据'), centerTitle: true),
        body: Container(
          height: double.infinity,
          width: double.infinity,
          color: const Color.fromARGB(255, 196, 173, 181),
          child: SafeArea(
            child: GridView.count(
              childAspectRatio: 3,
              crossAxisCount: 2,
              children: List.generate(
                channelList.length,
                (index) => ChannelItem(channelList[index]),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
