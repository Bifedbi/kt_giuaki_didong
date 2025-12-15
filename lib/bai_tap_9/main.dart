import 'package:flutter/material.dart';
import 'screens/news_list_screen.dart';

//void main() {
//  runApp(const MyApp());
//}

class Bai9App extends StatelessWidget {
  const Bai9App({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'News App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const NewsListScreen(),
    );
  }
}