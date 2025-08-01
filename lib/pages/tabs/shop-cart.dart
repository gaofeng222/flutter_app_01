import 'package:flutter/material.dart';

class ShopCartPage extends StatefulWidget {
  const ShopCartPage({super.key});
  static const String title = '购物车';
  @override
  State<ShopCartPage> createState() => _ShopCartPageState();
}

class _ShopCartPageState extends State<ShopCartPage> {
  @override
  Widget build(BuildContext context) {
    return const Center(child: Text('购物车'));
  }
}