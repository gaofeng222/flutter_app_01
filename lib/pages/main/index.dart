import 'package:flutter/material.dart';
import 'package:flutter_app_01/pages/cart/index.dart';
import 'package:flutter_app_01/pages/category/index.dart';
import 'package:flutter_app_01/pages/home/index.dart';
import 'package:flutter_app_01/pages/mine/index.dart';

class MainPage extends StatefulWidget {
  const MainPage({Key? key}) : super(key: key);

  @override
  _MainPageState createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  List<Map<String, String>> _tabLists = [
    {
      'title': '首页',
      'icon': 'assets/images/icons/home.png',
      'active_icon': 'assets/images/icons/home-active.png',
    },
    {
      'title': '分类',
      'icon': 'assets/images/icons/cate.png',
      'active_icon': 'assets/images/icons/cate-active.png',
    },
    {
      'title': '购物车',
      'icon': 'assets/images/icons/cart.png',
      'active_icon': 'assets/images/icons/cart-active.png',
    },
    {
      'title': '我的',
      'icon': 'assets/images/icons/mine.png',
      'active_icon': 'assets/images/icons/mine-active.png',
    },
  ];

  int _currentIndex = 0;

  List<BottomNavigationBarItem> _getTabbarWidget() {
    return List.generate(_tabLists.length, (index) {
      var item = _tabLists[index];
      return BottomNavigationBarItem(
        icon: Image.asset(item['icon']!, width: 30, height: 30),
        activeIcon: Image.asset(item['active_icon']!, width: 30, height: 30),
        label: item['title'],
      );
    });
  }

  List<Widget> _getTabbarPage() {
    return [HomeView(), CategoryView(), CartView(), MineView()];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          '商城首页',
          style: TextStyle(fontSize: 16, color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Colors.black,
      ),
      body: IndexedStack(index: _currentIndex, children: _getTabbarPage()),
      bottomNavigationBar: BottomNavigationBar(
        onTap: (value) => setState(() => _currentIndex = value),
        currentIndex: _currentIndex,
        items: _getTabbarWidget(),
        showUnselectedLabels: true,
        unselectedItemColor: const Color.fromARGB(255, 141, 141, 141),
        showSelectedLabels: true,
        selectedItemColor: Colors.black,
        type: BottomNavigationBarType.fixed,
        selectedFontSize: 14.0, // Set fixed font size for selected item
        unselectedFontSize: 14.0, // S
      ),
    );
  }
}
