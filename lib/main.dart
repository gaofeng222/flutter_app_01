import 'package:flutter/material.dart';
import 'package:flutter_app_01/router/index.dart';

void main() => runApp(const MyWidget());

class MyWidget extends StatelessWidget {
  const MyWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return getRoutes();
  }
}
