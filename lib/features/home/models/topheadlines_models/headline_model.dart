import 'package:news_app/features/home/models/topheadlines_models/articles_model.dart';

class NewsDataModel {
  final String? status;
  final int? totalResults;
  final List<ArticleModel> articles;

  NewsDataModel({
    required this.status,
    required this.totalResults,
    required this.articles,
  });

  factory NewsDataModel.fromJson(
    Map<String, dynamic> json,
  ) {
    return NewsDataModel(
      status: json['status'] as String? ?? '',
      totalResults: json['totalResults'] as int? ?? 0,
      articles: (json['articles'] as List<dynamic>? ?? [])
          .map(
            (article) => ArticleModel.fromJson(
              article as Map<String, dynamic>,
            ),
          )
          .toList(),
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'totalResults': totalResults,
      'articles': articles
          .map((article) => article.toJson())
          .toList(),
    };
  }
}
