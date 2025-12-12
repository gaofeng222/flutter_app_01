import 'package:dio/dio.dart';

class GlobalConstants {
  static const String BASE_URL = "https://meikou-api.itheima.net/";
  static const int TIMEOUT = 10;
  static const String SUCCESS_CODE = "1";
}

class HttpConstants {
  static const String BANNER_LIST = "/home/banner";
  static const String CATEGORY_HEAD = "/home/category/head";
  static const String HOT_PREFERENCE = "/hot/preference";
  static const String HOT_INVOGUE = "/hot/inVogue";
  static const String HOT_ONESTOP = "/hot/oneStop";
}
