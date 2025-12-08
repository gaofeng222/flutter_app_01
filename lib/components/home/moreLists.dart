import 'package:flutter/material.dart';

class MoreLists extends StatefulWidget {
  const MoreLists({Key? key}) : super(key: key);

  @override
  _MoreListsState createState() => _MoreListsState();
}

class _MoreListsState extends State<MoreLists> {
  @override
  Widget build(BuildContext context) {
    return SliverGrid.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
      ),
      itemCount: 30,
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            alignment: Alignment.center,
            color: Colors.blue,
            child: Text(
              'More Lists ${index + 1}',
              style: TextStyle(color: Colors.white),
            ),
          ),
        );
      },
    );
  }
}
