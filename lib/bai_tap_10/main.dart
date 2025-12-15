import 'package:flutter/material.dart';
import 'product_list_screen.dart'; // Import màn hình danh sách

//void main() {
//  runApp(const MyApp());
//}

class Bai10App extends StatelessWidget {
  const Bai10App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter E-commerce',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const ProductListScreen(),
    );
  }
}