import 'package:flutter/material.dart';
import 'package:carousel_slider_plus/carousel_slider_plus.dart';
import 'package:flutter_app_01/models/slider.dart';

class MineSlider extends StatefulWidget {
  final List<BannerItem> imgList;
  const MineSlider({super.key, required this.imgList});

  @override
  State<StatefulWidget> createState() {
    return _MineSlider();
  }
}

class _MineSlider extends State<MineSlider> {
  int _current = 0;
  final CarouselSliderController _controller = CarouselSliderController();

  List<Widget> _imageSliders(List<BannerItem> imgList) {
    return imgList.map((item) {
      return Container(
        // margin: const EdgeInsets.all(5.0),
        child: ClipRRect(
          // borderRadius: const BorderRadius.all(Radius.circular(5.0)),
          child: Stack(
            children: <Widget>[
              Image.network(
                item.imgUrl,
                fit: BoxFit.cover,
                width: double.infinity,
              ),
              Positioned(
                bottom: 0.0,
                left: 0.0,
                right: 0.0,
                child: Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Color.fromARGB(200, 0, 0, 0),
                        Color.fromARGB(0, 0, 0, 0),
                      ],
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                    ),
                  ),
                  padding: const EdgeInsets.symmetric(
                    vertical: 10.0,
                    horizontal: 20.0,
                  ),
                  child: Text(
                    'No. ${imgList.indexOf(item) + 1} image',
                    style: const TextStyle(color: Colors.white, fontSize: 12.0),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        SizedBox(
          height: 220,
          width: double.infinity,
          child: Column(
            children: [
              Expanded(
                child: CarouselSlider(
                  items: _imageSliders(widget.imgList),
                  controller: _controller,
                  options: CarouselOptions(
                    autoPlay: true,
                    enlargeCenterPage: true,
                    aspectRatio: 2.0,
                    onPageChanged: (index, reason) {
                      setState(() => _current = index);
                    },
                  ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: widget.imgList.asMap().entries.map((entry) {
                  return GestureDetector(
                    onTap: () => _controller.animateToPage(entry.key),
                    child: Container(
                      width: 10.0,
                      height: 10.0,
                      margin: const EdgeInsets.symmetric(
                        vertical: 8.0,
                        horizontal: 4.0,
                      ),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color:
                            (Theme.of(context).brightness == Brightness.dark
                                    ? Colors.white
                                    : Colors.blue)
                                .withValues(
                                  alpha: _current == entry.key ? 0.9 : 0.4,
                                ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        ),
        Positioned(
          child: Container(
            height: 40,
            width: double.infinity,
            alignment: Alignment.centerLeft,
            margin: const EdgeInsets.symmetric(horizontal: 10.0),
            padding: EdgeInsets.only(left: 20),
            decoration: BoxDecoration(
              // ignore: deprecated_member_use
              color: Colors.black.withOpacity(0.3),
              borderRadius: BorderRadius.circular(50),
            ),
            child: Text("搜索...", style: TextStyle(color: Colors.white)),
          ),
        ),
      ],
    );
  }
}
