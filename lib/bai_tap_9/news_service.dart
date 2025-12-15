import 'dart:convert';
import 'package:http/http.dart' as http;
import 'data_model.dart';

class NewsService {
  Future<List<Article>> fetchNews() async {
    const apiKey = '3ea915cc75b24243bc1a1157993b88a5';
    const url = 'https://newsapi.org/v2/top-headlines?country=us&apiKey=$apiKey';

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = json.decode(response.body);
      final List<dynamic> articlesJson = data['articles'];
      return articlesJson.map((json) => Article.fromJson(json)).toList();
    } else {
      throw Exception('Lỗi tải tin tức: ${response.statusCode}');
    }
  }
}