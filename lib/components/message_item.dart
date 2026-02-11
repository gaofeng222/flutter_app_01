import 'package:flutter/material.dart';

class MessageItem extends StatelessWidget {
  const MessageItem(this.imageUrl, this.name, this.message, {super.key});

  final String imageUrl;
  final String name;
  final String message;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(10, 10, 10, 10),
      child: Row(
        children: [
          Image.network(imageUrl, width: 60.0, height: 60.0),
          SizedBox(width: 10.0),
          Column(
            // 列
            crossAxisAlignment: CrossAxisAlignment.start, // 文字方向
            children: [
              Text(
                name,
                style: const TextStyle(
                  // 设置字体样式
                  fontSize: 18,
                ),
              ),
              SizedBox(height: 5.0),
              Text(
                message,
                style: const TextStyle(
                  fontSize: 14,
                  color: Color.fromARGB(255, 100, 100, 100), // 文字颜色
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
