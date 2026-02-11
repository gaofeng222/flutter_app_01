import 'package:flutter/material.dart';
import 'package:flutter_app_01/pojo/channel.dart';

class ChannelItem extends StatelessWidget {
  const ChannelItem(this.channel, {super.key});
  final Channel channel;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(10, 10, 10, 10),
      child: Center(
        child: Container(
          // height: 40,
          width: double.infinity,
          color: Colors.white60,
          alignment: Alignment.center,
          child: Text(
            channel.name,
            style: const TextStyle(
              // 设置字体样式
              fontSize: 18,
            ),
          ),
        ),
      ),
    );
  }
}
