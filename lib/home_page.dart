import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Home")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            btn(context, "Profile", () => context.push('/profile')),
            btn(context, "Item", () => context.push('/home/item/1')),
            btn(context, "Catalog", () => context.push('/catalog')),
            btn(context, "Checkout", () async {
              final result = await context.push('/checkout');
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("Result: $result")),
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget btn(BuildContext c, String text, VoidCallback onTap) {
    return Card(
      child: ListTile(
        title: Text(text),
        onTap: onTap,
      ),
    );
  }
}