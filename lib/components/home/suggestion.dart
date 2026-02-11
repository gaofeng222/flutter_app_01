import 'package:flutter/material.dart';
import 'package:flutter_app_01/models/hot_preference.dart';

class Suggestion extends StatefulWidget {
  final HotPreferenceResult hotPreferenceResponse;
  const Suggestion({Key? key, required this.hotPreferenceResponse})
    : super(key: key);

  @override
  _SuggestionState createState() => _SuggestionState();
}

class _SuggestionState extends State<Suggestion> {
  Widget _builderHeader() {
    return Container(
      padding: EdgeInsets.all(10),
      child: Row(
        children: [
          Text(
            "特惠推荐",
            style: TextStyle(
              fontSize: 18,
              color: Color.fromARGB(255, 86, 24, 20),
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(width: 10),
          Text(
            "精选优惠攻略",
            style: TextStyle(
              fontSize: 12,
              color: Color.fromARGB(255, 86, 24, 20),
            ),
          ),
        ],
      ),
    );
  }

  Widget _builderLeft() {
    return Container(
      width: 80,
      height: 120,
      alignment: Alignment.centerLeft,
      margin: EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        image: DecorationImage(
          image: AssetImage("assets/images/red-money.png"),
        ),
      ),
    );
  }

  List<HotPreferenceProduct> _builderRight() {
    return widget.hotPreferenceResponse.subTypes.first.goodsItems.items
        .take(3)
        .toList();
  }

  List<Widget> _builderRightItem() {
    List<HotPreferenceProduct> lists = _builderRight();
    return List.generate(lists.length, (index) {
      return Container(
        width: 90,
        margin: EdgeInsets.only(right: 4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.network(lists[index].picture, fit: BoxFit.cover, height: 100),
            Container(
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 189, 47, 37),
                borderRadius: BorderRadius.circular(20),
              ),
              width: 80,
              height: 26,
              margin: EdgeInsets.symmetric(vertical: 10),
              alignment: Alignment.center,
              child: Text(
                "¥${lists[index].price}",
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        // 背景图片
        image: DecorationImage(
          image: AssetImage('assets/images/banner-bg.png'),
          opacity: 0.5,
          fit: BoxFit.cover,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _builderHeader(),
          Row(
            children: [
              _builderLeft(),
              Expanded(child: Row(children: _builderRightItem())),
            ],
          ),
        ],
      ),
    );
  }
}
