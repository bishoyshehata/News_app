import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:news_app/core/datasource/remote_data/api_service.dart';
import 'package:news_app/features/home/models/topheadlines_models/articles_model.dart';
import 'package:news_app/features/home/models/topheadlines_models/headline_model.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ApiService apiService = ApiService();

  late Future<NewsDataModel> topHeadlines;
  late Future<NewsDataModel> everything;

  @override
  void initState() {
    super.initState();

    topHeadlines = apiService.getTopHeadlines();
    everything = apiService.getEverything();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('News App'),
        centerTitle: true,
      ),
      body: FutureBuilder<NewsDataModel>(
        future: topHeadlines,
        builder: (context, snapshot) {
          if (snapshot.connectionState ==
              ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Text('Error: ${snapshot.error}'),
            );
          }

          if (snapshot.hasData) {
            final news = snapshot.data!;

            return ListView.builder(
              itemCount: news.articles.length,
              itemBuilder: (context, index) {
                final article = news.articles[index];

                return ListTile(
                  title: Text(article.title ?? ''),
                  subtitle: Text(article.description ?? ''),
                );
              },
            );
          }

          return const Center(
            child: Text('No news available'),
          );
        },
      ),
    );
  }
}
