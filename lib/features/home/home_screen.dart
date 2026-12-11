import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:news_app/features/home/models/articles_model.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    getNews();

    super.initState();
  }

  Future<void> getNews() async {
    try {
      final Uri url = Uri.https(
        'newsapi.org',
        'v2/top-headlines',
        {
          'apiKey': '779e67d034cd4ae9ab12d17a783273eb',
          'country': 'us',
        },
      );
      debugPrint(url.toString());
      final response = await http.get(url);

      if (response.statusCode == 200) {
        debugPrint('Success');
        final articles =
            jsonDecode(response.body)['articles']
                .map(
                  (article) =>
                      ArticleModel.fromJson(article),
                )
                .toList();
        debugPrint(articles.toString());
      } else {
        debugPrint('Error: ${response.statusCode}');
        debugPrint(response.body);
      }
    } catch (e) {
      debugPrint('Exception: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('News App'),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
    );
  }
}
