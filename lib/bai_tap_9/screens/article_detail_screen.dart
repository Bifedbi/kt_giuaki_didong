import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../data_model.dart';

class ArticleDetailScreen extends StatelessWidget {
  final Article article;

  const ArticleDetailScreen({super.key, required this.article});

  Future<void> _launchURL() async {
    final Uri url = Uri.parse(article.url);
    if (!await launchUrl(url)) {
      throw Exception('Không thể mở link $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Chi tiết bài viết")),
      body: SingleChildScrollView( // Thêm cái này để không bị lỗi tràn màn hình
        child: Column(
          children: [
            Image.network(article.urlToImage),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(article.title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  Text(article.description, style: const TextStyle(fontSize: 16)),
                  const SizedBox(height: 20),
                  Center(
                    child: ElevatedButton(
                      onPressed: _launchURL,
                      child: const Text("Đọc bài gốc"),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}