import 'package:app/models/article_model.dart';
import 'package:app/services/api_client.dart';
import 'package:flutter/foundation.dart';

class News {
  List<ArticleModel> news = [];

  Future<void> getNews() async {
    try {
      final list = await ApiClient.fetchApi('everything', {
        "q": "world",
        "sortBy": "popularity",
        "language":"en",
      });
      news = list
          .map(ArticleModel.fromJson)
          .where(
            (a) =>
                (a.title ?? '').isNotEmpty &&
                (a.url ?? '').isNotEmpty &&
                (a.urlToImage ?? '').isNotEmpty,
          )
          .toList();
    } catch (e) {
      debugPrint('getNews error: $e');
    }
  }
}
