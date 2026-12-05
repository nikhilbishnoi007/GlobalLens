import 'dart:convert';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;

class ApiClient {
  static Future<List<Map<String, dynamic>>> fetchApi(
    String endPoint,
    Map<String, String> query,
  ) async {
    final base=dotenv.get("BASE",fallback: ""); 
    final key=dotenv.get("API_KEY",fallback: "");
    if(base.isEmpty && key.isEmpty){
        return[];
    }
    final uri=Uri.parse('$base/$endPoint').replace(queryParameters:{...query,'apiKey':key});
    final response=await http.get(uri);
      if (response.statusCode != 200) {
      return [];
    }
    final jsonData=jsonDecode(response.body);
    if (jsonData['status'] != 'ok') return [];
    return List<Map<String, dynamic>>.from(jsonData['articles'] ?? []);

  }
}
