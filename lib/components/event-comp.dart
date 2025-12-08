import 'package:flutter/material.dart';

class ChildComp extends StatelessWidget {
  final int? index;
  final Function(int index) changeParentState;
  const ChildComp({ Key? key, this.index, required this.changeParentState }) : super(key: key);
  
  @override
  Widget build(BuildContext context){
    return Container(
      child: Container(
         child: Column(
           children: [
             Text('Child $index'),
             TextButton(onPressed: (){
                changeParentState(3);
             }, child: Text("改变父组件状态"))
           ],
         ),
      ),
    );
  }
}