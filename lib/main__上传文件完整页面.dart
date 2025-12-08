import 'dart:math';

import 'package:flutter/material.dart';
import 'package:get/get_connect/http/src/utils/utils.dart';

void main() => runApp(const MyWidget());

class MyWidget extends StatelessWidget {
  const MyWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          title: Text(
            '上传文件',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
          leading: IconButton(
            icon: Icon(Icons.arrow_back_ios),
            onPressed: () {},
          ),
        ),
        body: HomePage(),
      ),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentInddex = 0;
  List<String> images = [
    "https://s41.ax1x.com/2025/12/06/pZmsOmQ.jpg",
    "https://s41.ax1x.com/2025/12/06/pZmsHl8.png",
    "https://s41.ax1x.com/2025/12/06/pZmsXwj.jpg",
    "https://s41.ax1x.com/2025/12/06/pZmsjTs.jpg",
    "https://s41.ax1x.com/2025/12/06/pZmykm4.jpg",
    "https://s41.ax1x.com/2025/12/06/pZmyA0J.jpg",
    "https://s41.ax1x.com/2025/12/06/pZmyxDe.jpg",
    "https://s41.ax1x.com/2025/12/06/pZmsqOg.jpg",
    "https://s11.ax1x.com/2023/02/17/pSbqGkT.jpg",
  ];
  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: <Widget>[
        SliverToBoxAdapter(
          child: Column(
            children: <Widget>[
              Container(
                margin: EdgeInsets.all(20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(
                      child: Column(
                        spacing: 10,
                        children: [
                          Container(
                            width: 70,
                            height: 70,
                            decoration: BoxDecoration(
                              color: Colors.blue,
                              borderRadius: BorderRadius.circular(50),
                            ),
                            child: Center(
                              child: Image.asset(
                                "assets/images/icons/p1.png",
                                fit: BoxFit.contain,
                                width: 30,
                              ),
                            ),
                          ),
                          Text('相册'),
                        ],
                      ),
                    ),
                    SizedBox(
                      child: Column(
                        spacing: 10,
                        children: [
                          Container(
                            width: 70,
                            height: 70,
                            decoration: BoxDecoration(
                              color: const Color.fromARGB(255, 79, 216, 152),
                              borderRadius: BorderRadius.circular(50),
                            ),
                            child: Center(
                              child: Image.asset(
                                "assets/images/icons/v1.png",
                                fit: BoxFit.contain,
                                width: 30,
                              ),
                            ),
                          ),
                          Text('视频'),
                        ],
                      ),
                    ),
                    SizedBox(
                      child: Column(
                        spacing: 10,
                        children: [
                          Container(
                            width: 70,
                            height: 70,
                            decoration: BoxDecoration(
                              color: const Color.fromARGB(255, 255, 201, 39),
                              borderRadius: BorderRadius.circular(50),
                            ),
                            child: Center(
                              child: Image.asset(
                                "assets/images/icons/c1.png",
                                fit: BoxFit.contain,
                                width: 30,
                              ),
                            ),
                          ),
                          Text('拍照'),
                        ],
                      ),
                    ),
                    SizedBox(
                      child: Column(
                        spacing: 10,
                        children: [
                          Container(
                            width: 70,
                            height: 70,
                            decoration: BoxDecoration(
                              color: const Color.fromARGB(255, 42, 221, 123),
                              borderRadius: BorderRadius.circular(50),
                            ),
                            child: Center(
                              child: Image.asset(
                                "assets/images/icons/f1.png",
                                fit: BoxFit.contain,
                                width: 30,
                              ),
                            ),
                          ),
                          Text('文档'),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                child: Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: '您也可以登录 ',
                        style: TextStyle(fontSize: 10, color: Colors.grey),
                      ),
                      TextSpan(
                        text: 'www.baidu.com',
                        style: TextStyle(
                          color: const Color.fromARGB(255, 105, 165, 255),
                          decoration: TextDecoration.underline,
                          decorationColor: const Color.fromARGB(
                            255,
                            105,
                            165,
                            255,
                          ),
                        ),
                      ),
                      TextSpan(
                        text: '  直接在网页上拖拽上传图片',
                        style: TextStyle(fontSize: 10, color: Colors.grey),
                      ),
                    ],
                  ),
                ),
              ),
              Container(
                alignment: Alignment.topLeft,
                margin: EdgeInsets.only(left: 10, top: 30),
                child: Text('最近使用的照片', style: TextStyle()),
              ),
              Container(
                padding: EdgeInsets.all(10),
                height: 800, // 示例高度，根据需要调整
                child: GridView.count(
                  crossAxisCount: 3,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                  childAspectRatio: 1.0,
                  physics: NeverScrollableScrollPhysics(),
                  children: List.generate(images.length, (index) {
                    return Stack(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.all(Radius.circular(10)),
                            color: Color(
                              (Random().nextDouble() * 0xFFFFFF).toInt(),
                              // ignore: deprecated_member_use
                            ).withOpacity(0.5),
                          ),
                          alignment: Alignment.center,
                          clipBehavior: Clip.hardEdge,
                          child: Image.network(
                            images[index],
                            fit: BoxFit.cover,
                            width: double.infinity,
                            height: double.infinity,
                          ),
                        ),
                        Positioned(
                          right: 10,
                          top: 10,
                          child: Container(
                            width: 14,
                            height: 14,
                            decoration: BoxDecoration(
                              // ignore: deprecated_member_use
                              color: _currentInddex == index
                                  ? Colors.blue
                                  : Colors.transparent,
                              border: _currentInddex == index
                                  ? Border.all(
                                      width: 0,
                                      color: Colors.transparent,
                                    )
                                  : Border.all(color: Colors.white, width: 1),
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                      ],
                    );
                  }),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
