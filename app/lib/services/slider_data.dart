import 'dart:convert';
import 'package:app/models/slider_model.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;

class SliderData{
  List<SliderModel> topNews = [];

  Future<void> getTopNews() async {
    try {
      final url = dotenv.get("TOPNEWS_API", fallback: '');
      if (url.isEmpty) {
        debugPrint('TOPNEWS_API missing in .env');
        return;
      }
      final response = await http.get(Uri.parse(url));
      if (response.statusCode != 200) {
        debugPrint('API error: ${response.statusCode} ${response.body}');
        return;
      }
      final jsonData = jsonDecode(response.body);

      if (jsonData['status'] == 'ok') {
        final List list = jsonData['articles'] ?? [];
        topNews = list
            .map((e) => SliderModel.fromJson(e as Map<String, dynamic>))
            .where(
              (a) =>
                  (a.title ?? '').isNotEmpty &&
                 (a.url ?? '').isNotEmpty &&
                  (a.urlToImage ?? '').isNotEmpty,
            ).toList();
      }
    } catch (e) {
      debugPrint('getNews error: $e');
    }
  }
}
