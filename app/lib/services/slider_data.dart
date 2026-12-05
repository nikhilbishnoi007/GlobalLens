import 'package:app/models/slider_model.dart';
import 'package:app/services/api_client.dart';
import 'package:flutter/foundation.dart';

class SliderData {
  List<SliderModel> topNews = [];

  Future<void> getTopNews() async {
    try {
      final list = await ApiClient.fetchApi("top-headlines", {
        "country": "us",
        "category": "business",
      });

      topNews = list
          .map(SliderModel.fromJson)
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
