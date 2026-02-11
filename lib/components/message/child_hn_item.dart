import 'package:flutter/material.dart';

class ChildHnItem extends StatelessWidget {
  const ChildHnItem({super.key, required this.name, required this.onDelete});

  final String name;
  final Function onDelete;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          width: double.infinity,
          color: Colors.white60,
          margin: EdgeInsets.all(10),
          child: Center(child: Text(name)),
        ),
        Positioned(
          right: 14,
          top: 14,
          child: IconButton(
            onPressed: () {
              // 删除操作
              // 显示删除确认对话框
              showDialog(
                context: context,
                builder: (context) {
                  return AlertDialog(
                    title: Text('确认删除'),
                    content: Text('确定要删除 $name 吗？'),
                    actions: [
                      TextButton(
                        onPressed: () {
                          // 取消删除
                          Navigator.of(context).pop();
                        },
                        child: Text('取消'),
                      ),
                      TextButton(
                        onPressed: () {
                          // 确认删除
                          // 执行删除操作
                          onDelete();
                          // 关闭对话框
                          Navigator.of(context).pop();
                        },
                        child: Text('删除'),
                      ),
                    ],
                  );
                },
              );
            },
            icon: Icon(Icons.delete),
          ),
        ),
      ],
    );
  }
}
