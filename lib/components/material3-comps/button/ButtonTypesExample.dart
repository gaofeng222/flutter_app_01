import 'package:flutter/material.dart';
import 'package:flutter_app_01/components/material3-comps/button/ButtonTypesGroup.dart';

class ButtonTypesExample extends StatelessWidget {
  const ButtonTypesExample({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(4.0),
      child: Row(
        children: <Widget>[
          Spacer(),
          ButtonTypesGroup(enable: true),
          ButtonTypesGroup(enable: false),
          Spacer(),
        ],
      ),
    );
  }
}
