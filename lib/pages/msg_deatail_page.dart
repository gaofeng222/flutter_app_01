import 'package:flutter/material.dart';



class MessageDetailPage extends StatelessWidget {
  const MessageDetailPage({super.key,required this.id});
  final String id; 

  // final Map arguments;
  // MessageDetailPage({super.key, required this.arguments});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        title: Text('消息详情'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('消息详情 id: $id'),
            ElevatedButton(onPressed: (){
              // Navigator.pop(context);
              // showDialog(
              //     barrierDismissible: true, //表示点击灰色背景的时候是否消失弹出框
              //     context: context,
              //     builder: (context) {
              //       // ---- 返回一个AlertDialog
              //       return AlertDialog(
              //         title: const Text("提示信息"),
              //         content: const Text("您确定要删除吗?"),
              //         // ---- 添加两个按钮
              //         actions: <Widget>[
              //           TextButton(
              //             child: const Text("取消"),
              //             onPressed: () {
              //               print("点击了取消按钮");

              //               Navigator.pop(context); // 关闭窗口
              //             },
              //           ),
              //           TextButton(
              //             child: const Text("确定"),
              //             onPressed: () {
              //               print("点击了确定按钮");
              //               Navigator.pop(context);     // 关闭窗口
              //             },
              //           )
              //         ],
              //       );
              //     });
            
            // showDialog(
            //       barrierDismissible: true, //表示点击灰色背景的时候是否消失弹出框
            //       context: context,
            //       builder: (context) {
            //         // ---- 创建SimpleDialog
            //         return SimpleDialog(
            //           title: const Text("请选择"),
            //           // ---- children是各个选项，这里使用的是SimpleDialogOption创建
            //           children: <Widget>[
            //             SimpleDialogOption(
            //               child: const Text("选项一"),
            //               onPressed: () {
            //                 print("点击了选项一");
            //                 Navigator.pop(context);     // 关闭窗口
            //               },
            //             ),
            //             const Divider(),
            //             SimpleDialogOption(
            //               child: const Text("选项二"),
            //               onPressed: () {
            //                 print("点击了选项二");
            //                 Navigator.pop(context);     // 关闭窗口
            //               },
            //             ),
            //             const Divider(),
            //             SimpleDialogOption(
            //               child: const Text("选项三"),
            //               onPressed: () {
            //                 print("点击了选项三");
            //                 Navigator.pop(context);     // 关闭窗口
            //               },
            //             ),
            //           ],
            //         );
            //       });
            showModalBottomSheet(
                  context: context,
                  builder: (context) {
                    // ---- 创建Widget用于显示
                    return SizedBox(
                      height: 220,
                      child: Column(
                        children: <Widget>[
                          ListTile(
                            title: const Text("点赞"),
                            onTap: () {
                              print("点击了点赞");
                              Navigator.pop(context);
                            },
                          ),
                          const Divider(),
                          ListTile(
                            title: const Text("转发"),
                            onTap: () {
                              print("点击了转发");
                              Navigator.pop(context);
                            },
                          ),
                          const Divider(),
                          ListTile(
                            title: const Text("收藏"),
                            onTap: () {
                              print("点击了收藏");
                              Navigator.pop(context);
                            },
                          )
                        ],
                      ),
                    );
                  });
            
            }, child: Text('返回上一页'))
          ],
        )
      )

    );
  }
}