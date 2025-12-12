// import 'dart:convert';

// import 'package:flutter_app_01/pages/mock/Album.dart';
// import 'package:http/http.dart' as http;

// Future<Album> fetchAlbum() async {
//   final response = await  http.get(Uri.parse('https://jsonplaceholder.typicode.com/albums/2'));
//   if (response.statusCode == 200) {
//     // If the server did return a 200 OK response,
//     // then parse the JSON.
//     return Album.fromJson(jsonDecode(response.body) as Map<String, dynamic>);
//   } else {
//     // If the server did not return a 200 OK response,
//     // then throw an exception.
//     throw Exception('Failed to load album');
//   }
// }

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_app_01/utils/globalData.dart';

class DioHttp {
  final _dio = Dio();
  DioHttp() {
    _dio.options
      ..baseUrl = GlobalConstants.BASE_URL
      ..connectTimeout =
          Duration(seconds: 5) //5s
      ..receiveTimeout = Duration(seconds: 5); //5s

    _addInterceptors();
  }

  void _addInterceptors() {
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (request, handler) async {
          print("请求开始: ${request.path}");
          handler.next(request);
        },
        onResponse: (response, handler) async {
          print("响应开始: ${response.statusCode}");
          if (response.statusCode! >= 200 && response.statusCode! < 300) {
            handler.next(response);
            return;
          }
          handler.reject(DioException(requestOptions: response.requestOptions));
        },
        onError: (error, handler) async {
          print("错误开始: ${error.message}");
        },
      ),
    );
  }

  Future<dynamic> get(
    String url, {
    Map<String, dynamic>? queryParameters,
  }) async {
    return _handleResponse(_dio.get(url, queryParameters: queryParameters));
  }

  // 解构 返回的结果
  Future<dynamic> _handleResponse(Future<Response<dynamic>> task) async {
    try {
      Response<dynamic> res = await task;
      final data = res.data as Map<String, dynamic>;
      if (data['code'] == GlobalConstants.SUCCESS_CODE) {
        return data['result'];
      }
      throw Exception(data['message'] ?? "加载数据异常");
    } on Exception catch (e) {
      // TODO
      throw Exception(e);
    }
  }
}

final dioRequest = DioHttp();
