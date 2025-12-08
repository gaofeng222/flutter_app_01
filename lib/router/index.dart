import 'package:flutter/material.dart';
import 'package:flutter_app_01/pages/login/index.dart';
import 'package:flutter_app_01/pages/main/index.dart';

Map<String, Widget Function(BuildContext)> routes = {
  '/': (context) => MainPage(),
  '/login': (context) => LoginPage(),
};

Widget getRoutes() {
  return MaterialApp(routes: routes);
}
