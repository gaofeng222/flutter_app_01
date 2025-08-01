import 'package:flutter/material.dart';

class TdDesignPage extends StatefulWidget {
  const TdDesignPage({super.key});

  @override
  State<TdDesignPage> createState() => _TdDesignPageState();
}

class _TdDesignPageState extends State<TdDesignPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('TdDesignPage'),
      ),
      body: Center(
        child: Column(
          children: [
            Text('TdDesignPage'),
          ],
        ),
      ),
    );
  }
}