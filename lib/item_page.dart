import 'package:flutter/material.dart';

class ItemPage extends StatelessWidget {
  final String id;

  const ItemPage({required this.id});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Item $id")),
      body: Center(child: Text("Item ID: $id")),
    );
  }
}