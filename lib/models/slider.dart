class BannerItem {
  String id;
  String imgUrl;
  BannerItem({required this.id, required this.imgUrl});

  // 定义一个factory方法
  factory BannerItem.fromJson(Map<String, dynamic> json) {
    return BannerItem(id: json['id'], imgUrl: json['imgUrl']);
  }
}
