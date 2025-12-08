import 'package:flutter/material.dart';
import 'package:flutter_app_01/components/home/Hot.dart';
import 'package:flutter_app_01/components/home/moreLists.dart';
import 'package:flutter_app_01/components/home/slider.dart';
import 'package:flutter_app_01/components/home/suggestion.dart';
import 'package:flutter_app_01/pages/category/index.dart';

class HomeView extends StatefulWidget {
  const HomeView({Key? key}) : super(key: key);

  @override
  _HomeViewState createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  List<Widget> _getScrollItems() {
    return [
      SliverToBoxAdapter(child: MineSlider()),
      SliverToBoxAdapter(child: SizedBox(height: 10)),
      SliverToBoxAdapter(child: CategoryView()),
      SliverToBoxAdapter(child: SizedBox(height: 10)),
      SliverToBoxAdapter(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Suggestion(),
        ),
      ),
      SliverToBoxAdapter(child: SizedBox(height: 10)),
      SliverToBoxAdapter(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Flex(
            spacing: 10,
            direction: Axis.horizontal,
            children: [
              Expanded(child: Hot()),
              Expanded(child: Hot()),
            ],
          ),
        ),
      ),
      SliverToBoxAdapter(child: SizedBox(height: 10)),
      MoreLists(),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(slivers: _getScrollItems());
  }
}
