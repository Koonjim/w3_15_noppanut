import 'dart:convert';

import 'package:w3_15_noppanut/user_model.dart';
import 'package:http/http.dart' as http;

class ApiService {
  static Future<List<User>> fetchUser() async {
    final response = await http.get(
      Uri.parse("https://696457cfe8ce952ce1f16ea9.mockapi.io/users"),
    );

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((e) => User.fromJson(e)).toList();
    } else {
      throw Exception('โหลดข้อมูลไม่สำเร็จ');
    }
  }
}
