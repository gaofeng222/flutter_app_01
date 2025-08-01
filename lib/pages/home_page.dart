import 'package:flutter/material.dart';
import 'package:flutter_app_01/pages/tabs/home.dart';
import 'package:flutter_app_01/pages/tabs/message.dart';
import 'package:flutter_app_01/pages/tabs/my.dart';
import 'package:flutter_app_01/pages/tabs/publish_page.dart';
import 'package:flutter_app_01/pages/tabs/shop-cart.dart';




class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentTabIndex = 0;
  // final List<Widget> _tabsPage = const  [
  //   HomepPage(),
  //   MessagePage(),
  //   PublishPage(),
  //   ShopCartPage(),
  //   UserCerterPage(),
  // ];
  // // 五个页面的title
  // final List<String> _tabsTitle = const [
  //   HomepPage.title,
  //   MessagePage.title,
  //   PublishPage.title,
  //   ShopCartPage.title,
  //   UserCerterPage.title,
  // ];


final Map<String, Widget > _tabsIcon = {
  HomeMainPage.title: HomeMainPage(),
  MessagePage.title: MessagePage(),
  PublishPage.title: PublishPage(),
  ShopCartPage.title: ShopCartPage(),
  UserCerterPage.title: UserCerterPage(),
};


  _handleChnageTab(int value) {
    setState(() {
      _currentTabIndex = value;
    });
    print(_tabsIcon.keys.toList()[value]);
  }
  
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        title: Text(_tabsIcon.keys.toList()[_currentTabIndex]),
      ),
      body: _tabsIcon.values.toList()[_currentTabIndex],
      bottomNavigationBar: BottomNavigationBar(
        onTap: (value) => {
          _handleChnageTab(value)
        },
        currentIndex: _currentTabIndex,
        fixedColor: Colors.green,  
        iconSize: 25,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: '咸鱼',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.message),
            label: '消息',
          ),
          BottomNavigationBarItem(
              icon: Icon(Icons.add),
              label: "发布"
          ),
          BottomNavigationBarItem(
            label:'购物车',
            icon: Icon(Icons.shopping_cart),
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: '我的',
          ),
        ]
        ),
        floatingActionButton: Container(      // 这里使用Container包裹，是为了调整FloatingActionButton的大小和微调一下按钮位置
          height: 60,
          width: 60,
          padding: const EdgeInsets.all(2),
          margin: const EdgeInsets.only(top:6),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(30),
          ),
          child: FloatingActionButton(
            backgroundColor: _currentTabIndex == 2 ? Colors.green : Colors.blue, // 这里主要是设置中间按钮的颜色，当选中了tabbar中间的按钮的时候，则将悬浮按钮的颜色改为绿色
            onPressed: () {
              // 当点击悬浮按钮的时候，选中发布页面
              setState(() {
                _currentTabIndex = 2;
              });
            },
            child: const Icon(Icons.add,color: Colors.white,),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,  // 设置悬浮按钮的位置
    );
  }
  
  
}