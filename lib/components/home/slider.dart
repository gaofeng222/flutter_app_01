import 'package:flutter/material.dart';

class MineSlider extends StatefulWidget {
  const MineSlider({Key? key}) : super(key: key);

  @override
  _MineSliderState createState() => _MineSliderState();
}

class _MineSliderState extends State<MineSlider> {
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Container(
        height: 220,
        color: Colors.blue,
        alignment: Alignment.center,
        child: Text("轮播图", style: TextStyle(color: Colors.white)),
      ),
    );
  }
}
