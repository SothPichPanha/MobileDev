import 'package:flutter/material.dart';

class CatalogPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final items = [];

    Widget body;

    if (items.isEmpty) {
      body = Center(child: Text("No items"));
    } else {
      body = ListView.builder(
        itemCount: items.length,
        itemBuilder: (_, i) => ListTile(title: Text(items[i])),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text("Catalog")),
      body: body,
    );
  }
}