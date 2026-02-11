import 'package:flutter/material.dart';

void main() => runApp(const MyWidgetHello());

// class MyWidget extends StatefulWidget {
//   const MyWidget({Key? key}) : super(key: key);

//   State<MyWidget> createState() => _MyWidgetState();
// }

// class _MyWidgetState extends State<MyWidget> {
//   @override
//   Widget build(BuildContext context) {
//     print("$context");
//     return MaterialApp(
//       title: "我的第一个商城app",
//       home: Scaffold(
//         appBar: AppBar(
//           title: Text(
//             'Scaffold 示例',
//             style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//           ),
//           centerTitle: true,
//           // backgroundColor: Colors.pink,
//         ),
//         body: Container(
//           child: const Column(
//             children: [
//               MyWidgetHello(),
//               const Center(child: Text("中间部分2222")),
//             ],
//           ),
//         ),
//         bottomNavigationBar: Container(
//           height: 80,
//           color: Colors.pink,
//           child: Center(child: Text("底部导航栏")),
//         ),
//       ),
//     );
//   }
// }

// class MyWidgetHello extends StatelessWidget {
//   const MyWidgetHello({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: Scaffold(
//         body: Container(child: Center(child: Text("Hello World"))),
//       ),
//     );
//   }
// }

class MyWidgetHello extends StatefulWidget {
  const MyWidgetHello({super.key});

  @override
  State<MyWidgetHello> createState() {
    return _MyWidgetHelloState();
  }
}

class _MyWidgetHelloState extends State<MyWidgetHello> {
  int count = 0;

  _changeCount() {
    setState(() {
      count++;
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    print("有状态组件的initState方法");
  }

  @override
  void didChangeDependencies() {
    // TODO: implement didChangeDependencies
    print("有状态组件的didChangeDependencies方法");
  }

  @override
  void deactivate() {
    // TODO: implement deactivate
    print("有状态组件的deactivate方法");
  }

  @override
  void dispose() {
    // TODO: implement dispose
    print("有状态组件的dispose方法");
  }

  @override
  void didUpdateWidget(covariant MyWidgetHello oldWidget) {
    // TODO: implement didUpdateWidget
    print("有状态组件的didUpdateWidget方法");
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Container(
          color: Colors.pink,
          width: MediaQuery.of(context).size.width,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Hello World"),
              WorldTest(),
              ElevatedButton(
                onPressed: _changeCount,
                child: Text("点击我 $count"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class WorldTest extends StatelessWidget {
  const WorldTest({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    print("无状态组件的build方法");
    return Container(child: Text("World Test"));
  }
}
