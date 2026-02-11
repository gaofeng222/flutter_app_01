import 'package:flutter/material.dart';
import 'package:flutter_app_01/apis/home.dart';
import 'package:flutter_app_01/components/home/Hot.dart';
import 'package:flutter_app_01/components/home/moreLists.dart';
import 'package:flutter_app_01/components/home/slider.dart';
import 'package:flutter_app_01/components/home/suggestion.dart';
import 'package:flutter_app_01/components/home/category.dart';
import 'package:flutter_app_01/models/category.dart';
import 'package:flutter_app_01/models/hot_preference.dart';
import 'package:flutter_app_01/models/slider.dart';
import 'package:flutter_app_01/models/slider.dart';

class HomeView extends StatefulWidget {
  const HomeView({Key? key}) : super(key: key);

  @override
  _HomeViewState createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  List<BannerItem> _imgList = [];
  // ignore: unused_field
  List<CategoryItem> _categoryList = [];
  HotPreferenceResult _hotPreferenceResponseLists = HotPreferenceResult(
    id: '',
    title: '',
    subTypes: [],
  );
  HotPreferenceResult _hotInvogue = HotPreferenceResult(
    id: '',
    title: '',
    subTypes: [],
  );
  List<Widget> _getScrollItems() {
    return [
      SliverToBoxAdapter(child: MineSlider(imgList: _imgList)),
      SliverToBoxAdapter(child: SizedBox(height: 10)),
      SliverToBoxAdapter(child: Category(categoryList: _categoryList)),
      SliverToBoxAdapter(child: SizedBox(height: 10)),
      SliverToBoxAdapter(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Suggestion(hotPreferenceResponse: _hotPreferenceResponseLists),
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
              Expanded(
                child: Hot(resultLists: _hotInvogue, type: 'hot'),
              ),
              Expanded(
                child: Hot(resultLists: _hotInvogue, type: 'stop'),
              ),
            ],
          ),
        ),
      ),
      SliverToBoxAdapter(child: SizedBox(height: 10)),
      MoreLists(),
    ];
  }

  @override
  void initState() {
    super.initState();
    _getBannerLists();
    _getCategoryLists();
    //获取优惠推荐
    _getHotPreferenceResponseLists();

    // 爆款推荐
    _getHotInvogue();
  }

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(slivers: _getScrollItems());
  }

  void _getBannerLists() async {
    final bannerLists = await getBannerLists();
    setState(() {
      _imgList = bannerLists; // Update state properly
    });
  }

  void _getCategoryLists() async {
    final categoryLists = await getCategoryLists();
    setState(() {
      _categoryList = categoryLists; // Update state properly
    });
  }

  void _getHotPreferenceResponseLists() async {
    final hotPreferenceResponseLists = await getHotPreferenceResponseLists();
    print(hotPreferenceResponseLists.subTypes);
    setState(() {
      _hotPreferenceResponseLists = hotPreferenceResponseLists;
    });
  }

  void _getHotInvogue() async {
    final hotInvogue = await getHotInvogue();
    print(hotInvogue);
    setState(() {
      _hotInvogue = hotInvogue;
    });
  }
}
