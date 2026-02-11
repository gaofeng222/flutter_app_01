import 'package:flutter_app_01/utils/request.dart';

Future<List<dynamic>> fetchChannels() async {
  final result = await dioRequest.get(
    'https://mock.presstime.cn/mock/698af414175f731e2bd6dcdf/api/channal-list',
  );
  // dioRequest._handleResponse returns the `result` object from the API
  // so access channels directly from the returned map
  if (result is Map<String, dynamic>) {
    return (result['channels']);
  } else {
    print('unexpected result type: ${result.runtimeType}');
  }
  return [];
}
