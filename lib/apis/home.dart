// 封装一个api，返回业务需要的数据

import 'package:flutter_app_01/models/category.dart';
import 'package:flutter_app_01/models/hot_preference.dart';
import 'package:flutter_app_01/models/slider.dart';
import 'package:flutter_app_01/utils/global_data.dart';
import 'package:flutter_app_01/utils/request.dart';

Future<List<BannerItem>> getBannerLists() async {
  // 模拟数据
  return (await dioRequest.get(HttpConstants.BANNER_LIST) as List).map((item) {
    print(item);
    return BannerItem.fromJson(item);
  }).toList();
}

Future<List<CategoryItem>> getCategoryLists() async {
  // 模拟数据
  return (await dioRequest.get(HttpConstants.CATEGORY_HEAD) as List).map((
    item,
  ) {
    print(item);
    return CategoryItem.fromJson(item);
  }).toList();
}

Future<HotPreferenceResult> getHotPreferenceResponseLists() async {
  // 模拟数据
  return HotPreferenceResult.fromJson(
    await dioRequest.get(HttpConstants.HOT_PREFERENCE),
  );
}

Future<HotPreferenceResult> getHotInvogue() async {
  // 模拟数据
  return HotPreferenceResult.fromJson(
    await dioRequest.get(HttpConstants.HOT_INVOGUE),
  );
}
