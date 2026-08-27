import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:code_x/mvvm/model/user_class.dart';

class UserServies {
  final String _baseurl = 'https://jsonplaceholder.typicode.com/posts/1';

  Future<UserClass> apidata() async {
    final response = await http.get(Uri.parse(_baseurl));
    try {
      if (response.statusCode == 200) {
        Map<String, dynamic> data = jsonDecode(response.body);
        return UserClass.fromJson(data);
      } else {
        throw Exception("Failed to load data : ${response.statusCode}");
      }
    } catch (e) {
      rethrow;
    }
  }
}
