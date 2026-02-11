import 'package:flutter/material.dart';

class ButtonTypesGroup extends StatelessWidget {
  const ButtonTypesGroup({super.key, required this.enable});

  final bool enable;

  @override
  Widget build(BuildContext context) {
    final VoidCallback? onPressed = enable ? () {} : null;
    return Padding(
      padding: const EdgeInsets.all(4.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: <Widget>[
          ElevatedButton(
            onPressed: onPressed,
            style: ButtonStyle(alignment: Alignment.center),
            child: const Text('Elevated Button'),
          ),
          FilledButton(
            child: const Text('Filled Button'),
            onPressed: onPressed,
          ),
          FilledButton.tonal(
            onPressed: onPressed,
            child: const Text("Filled tonal Button"),
          ),
          OutlinedButton(onPressed: onPressed, child: const Text('Outlined')),
          TextButton(onPressed: onPressed, child: const Text('Text')),
        ],
      ),
    );
  }
}
