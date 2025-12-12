class HotPreferenceResponse {
  final String code;
  final String msg;
  final HotPreferenceResult result;

  HotPreferenceResponse({
    required this.code,
    required this.msg,
    required this.result,
  });

  factory HotPreferenceResponse.fromJson(Map<String, dynamic> json) {
    return HotPreferenceResponse(
      code: json['code'] as String,
      msg: json['msg'] as String,
      result: HotPreferenceResult.fromJson(
        json['result'] as Map<String, dynamic>,
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {'code': code, 'msg': msg, 'result': result.toJson()};
  }
}

class HotPreferenceResult {
  final String id;
  final String title;
  final List<SubType> subTypes;

  HotPreferenceResult({
    required this.id,
    required this.title,
    required this.subTypes,
  });

  factory HotPreferenceResult.fromJson(Map<String, dynamic> json) {
    var subTypesList = json['subTypes'] as List;
    List<SubType> subTypes = subTypesList
        .map((subType) => SubType.fromJson(subType))
        .toList();

    return HotPreferenceResult(
      id: json['id'] as String,
      title: json['title'] as String,
      subTypes: subTypes,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'subTypes': subTypes.map((subType) => subType.toJson()).toList(),
    };
  }
}

class SubType {
  final String id;
  final String title;
  final GoodsItems goodsItems;

  SubType({required this.id, required this.title, required this.goodsItems});

  factory SubType.fromJson(Map<String, dynamic> json) {
    return SubType(
      id: json['id'] as String,
      title: json['title'] as String,
      goodsItems: GoodsItems.fromJson(
        json['goodsItems'] as Map<String, dynamic>,
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'title': title, 'goodsItems': goodsItems.toJson()};
  }
}

class GoodsItems {
  final int counts;
  final int pageSize;
  final int pages;
  final int page;
  final List<HotPreferenceProduct> items;

  GoodsItems({
    required this.counts,
    required this.pageSize,
    required this.pages,
    required this.page,
    required this.items,
  });

  factory GoodsItems.fromJson(Map<String, dynamic> json) {
    var itemsList = json['items'] as List;
    List<HotPreferenceProduct> items = itemsList
        .map((item) => HotPreferenceProduct.fromJson(item))
        .toList();

    return GoodsItems(
      counts: json['counts'] as int,
      pageSize: json['pageSize'] as int,
      pages: json['pages'] as int,
      page: json['page'] as int,
      items: items,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'counts': counts,
      'pageSize': pageSize,
      'pages': pages,
      'page': page,
      'items': items.map((item) => item.toJson()).toList(),
    };
  }
}

class HotPreferenceProduct {
  final String id;
  final String name;
  final String? desc;
  final double price;
  final String picture;
  final int orderNum;

  HotPreferenceProduct({
    required this.id,
    required this.name,
    this.desc,
    required this.price,
    required this.picture,
    required this.orderNum,
  });

  factory HotPreferenceProduct.fromJson(Map<String, dynamic> json) {
    return HotPreferenceProduct(
      id: json['id'] as String,
      name: json['name'] as String,
      desc: json['desc'] as String?,
      price: double.parse(json['price'] as String),
      picture: json['picture'] as String,
      orderNum: json['orderNum'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'desc': desc,
      'price': price.toString(),
      'picture': picture,
      'orderNum': orderNum,
    };
  }
}
