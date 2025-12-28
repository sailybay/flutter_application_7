import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_application_7/models/post_model.dart';

class PostService {
  static Future<List<Post>> fetchPosts() async {
    try {
      final response = await http.get(
        Uri.parse('https://jsonplaceholder.typicode.com/posts'),
      );

      if (response.statusCode == 200) {
        final List<dynamic> jsonData = jsonDecode(response.body);

        return jsonData.map((json) => Post.fromJson(json)).toList();
      } else {
        throw Exception('Ошибка сервера');
      }
    } catch (e) {
      throw Exception('Ошибка загрузки данных');
    }
  }
}
