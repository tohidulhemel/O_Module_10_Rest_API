import 'package:flutter/material.dart';

import 'screens/product_list_screen.dart';

void main() {
  runApp(const OstadCrudApp());
}

class OstadCrudApp extends StatelessWidget {
  const OstadCrudApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: true,
      title: 'Ostad CRUD',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
        ),
        useMaterial3: true,
      ),
      home: const ProductListScreen(),
    );
  }
}