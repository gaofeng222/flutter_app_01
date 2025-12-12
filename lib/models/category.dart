/**
 * {"id":"1181622001","name":"气质女装","picture":"https://yjy-teach-oss.oss-cn-beijing.aliyuncs.com/meikou/c1/qznz.png","children":[{"id":"1191110001","name":"半裙","picture":"https://yjy-teach-oss.oss-cn-beijing.aliyuncs.com/meikou/c2/qznz_bq.png?quality=95&imageView","children":null,"goods":null}
 */

// 生成一个category模型
class CategoryItem {
  String id;
  String name;
  String picture;
  List<CategoryItem>? children;

  CategoryItem(this.id, this.name, this.picture, this.children);

  factory CategoryItem.fromJson(Map<String, dynamic> json) {
    return CategoryItem(
      json['id'],
      json['name'],
      json['picture'],
      json['children'] == null
          ? null
          : (json['children'] as List)
                .map((i) => CategoryItem.fromJson(i))
                .toList(),
    );
  }
}
