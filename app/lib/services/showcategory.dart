import 'package:app/models/showcategory_model.dart';
import 'package:app/services/api_client.dart';
import 'package:flutter/foundation.dart';

class ShowCategoryNews {
  List<ShowCategoryModel> showCategories = [];

  Future<void> getCategories(String category) async {
    try {
      final list = await ApiClient.fetchApi('top-headlines', {
        "country": "us",
        "category": category.toLowerCase(),
      });
      showCategories = list
          .map(ShowCategoryModel.fromJson)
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
