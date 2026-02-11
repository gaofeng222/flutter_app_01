import 'package:flutter/material.dart';

class ChildComp extends StatelessWidget {
  final int? index;
  final Function(int index) changeParentState;
  const ChildComp({super.key, this.index, required this.changeParentState});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text('Child $index'),
        TextButton(
          onPressed: () {
            changeParentState(3);
          },
          child: Text("改变父组件状态"),
        ),
      ],
    );
  }
}
