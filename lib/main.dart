import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'home_page.dart';
import 'profile_page.dart';
import 'item_page.dart';
import 'catalog_page.dart';
import 'checkout_page.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  final router = GoRouter(
    routes: [
      GoRoute(path: '/', builder: (_, __) => HomePage()),
      GoRoute(path: '/profile', builder: (_, __) => ProfilePage()),
      GoRoute(
        path: '/home/item/:id',
        builder: (_, state) =>
            ItemPage(id: state.pathParameters['id']!),
      ),
      GoRoute(path: '/catalog', builder: (_, __) => CatalogPage()),
      GoRoute(path: '/checkout', builder: (_, __) => CheckoutPage()),
    ],
  );

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: router,
      theme: ThemeData(useMaterial3: true),
    );
  }
}