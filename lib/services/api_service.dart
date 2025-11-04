import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:newsapp/model/article_model.dart';

class ApiService {
  final String _endpointUrl =
      "https://newsapi.org/v2/top-headlines?country=us&apiKey=c1f59bf1afd44ebb83f8e3c84e3c06f3";

  Future<List<Article>> getArticle() async {
    try {
      final uri = Uri.parse(_endpointUrl);
      final response = await http.get(uri);

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body) as Map<String, dynamic>;
        final articlesJson = json['articles'] as List<dynamic>;

        return articlesJson
            .map((item) => Article.fromJson(item as Map<String, dynamic>))
            .toList();
      } else {
        throw Exception("Ошибка при получении статей: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("Не удалось загрузить статьи: $e");
    }
  }
}
