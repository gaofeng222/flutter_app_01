import 'package:flutter/material.dart';
import 'package:flutter_app_01/models/hot_preference.dart';

class Hot extends StatefulWidget {
  final HotPreferenceResult resultLists;
  final String type;
  const Hot({Key? key, required this.resultLists, required this.type})
    : super(key: key);

  @override
  _HotState createState() => _HotState();
}

class _HotState extends State<Hot> {
  Widget _builderHeader(bool isHot) {
    return Container(
      padding: EdgeInsets.all(10),
      child: Row(
        children: [
          Text(
            isHot ? "爆款推荐" : "一站买全",
            style: TextStyle(
              fontSize: 18,
              color: const Color.fromARGB(255, 175, 36, 36),
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(width: 10),
          Text(
            isHot ? "24小时热榜" : "搞定熊孩子",
            style: TextStyle(
              fontSize: 12,
              color: const Color.fromARGB(255, 37, 35, 23),
            ),
          ),
        ],
      ),
    );
  }

  List<HotPreferenceProduct> _builderLists() {
    return widget.resultLists.subTypes.first.goodsItems.items.take(2).toList();
  }

  List<Widget> _builderRightItem() {
    List<HotPreferenceProduct> lists = _builderLists();
    return List.generate(lists.length, (index) {
      return Container(
        width: 90,
        margin: EdgeInsets.only(right: 4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.network(lists[index].picture, fit: BoxFit.cover, height: 90),
            Container(
              width: 80,
              height: 26,
              alignment: Alignment.center,
              child: Text(
                "¥${lists[index].price}",
                style: TextStyle(
                  fontSize: 12,
                  color: const Color.fromARGB(255, 202, 74, 74),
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
    bool isHot = widget.type == "hot";
    return Container(
      height: 180,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: isHot
            ? const Color.fromARGB(255, 173, 218, 255)
            : const Color.fromARGB(255, 250, 244, 189),
      ),
      alignment: Alignment.center,
      child: Container(
        child: Column(
          spacing: 10,
          children: [
            _builderHeader(isHot),
            Row(children: _builderRightItem()),
          ],
        ),
      ),
    );
  }
}
