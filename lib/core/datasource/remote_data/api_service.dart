import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:news_app/features/home/models/topheadlines_models/headline_model.dart';

class ApiService {
  final String baseUrl = 'newsapi.org';
  final String apiKey = '779e67d034cd4ae9ab12d17a783273eb';

  Future<dynamic> get(
    String endPoint, {
    Map<String, String>? params,
  }) async {
    final Uri url = Uri.https(baseUrl, endPoint, {
      'apiKey': apiKey,
      ...?params,
    });
    final response = await http.get(url);
    return response;
  }

  Future<NewsDataModel> getTopHeadlines() async {
    try {
      final response = await get(
        'v2/top-headlines',
        params: {'country': 'us'},
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(
          response.body,
        );

        final headlineData = NewsDataModel.fromJson(data);

        return headlineData;
      } else {
        throw Exception(
          'Error: ${response.statusCode} - ${response.body}',
        );
      }
    } catch (e) {
      debugPrint('Exception: $e');
      rethrow;
    }
  }

  Future<NewsDataModel> getEverything() async {
    try {
      final response = await get(
        'v2/everything',
        params: {'q': 'bitcoin'},
      );

      if (response.statusCode == 200) {
        final everythingData = NewsDataModel.fromJson(
          jsonDecode(response.body),
        );

        return everythingData;
      } else {
        throw Exception(
          'Error: ${response.statusCode} - ${response.body}',
        );
      }
    } catch (e) {
      debugPrint('Exception: $e');
      rethrow;
    }
  }
}
