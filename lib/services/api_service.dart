import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:library_app/models/books.dart';

class ApiService {
  static const bookUrl = "https://192.168.21.240:5001/api/books";
  static const loginUrl = "http://192.168.20.65:5127/api/User/Login";
  static const registerUrl = "http://192.168.20.63:5127/api/User/Registration";

  static Future<bool> loginUser({
    required String userName,
    required String password,
  }) async {
    try {
      final response = await http.post(
        Uri.parse(loginUrl),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'userName': userName, 'password': password}),
      );
      return response.statusCode == 200;
    } catch (e) {
      print(e);
      return false;
    }
  }

  static Future<bool> registerUser({
    required String username,
    required String email,
    required String department,
    required String title,
    required String password,
    required int age,
  }) async {
    try {
      final response = await http.post(
        Uri.parse(registerUrl),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          'username': username,
          'email': email,
          'department': department,
          'title': title,
          'password': password,
          'age': age,
        }),
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        return true;
      } else {
        return false;
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<List<Book>> getBooks() async {
    try {
      final response = await http.get(Uri.parse(bookUrl));
      if (response.statusCode == 200) {
        final List<dynamic> jsonlist = jsonDecode(response.body);
        return jsonlist.map((e) => Book.fromJson(e)).toList();
      } else {
        throw Exception('failed to load books!');
      }
    } catch (e) {
      throw Exception(e);
    }
  }
}

// class ApiService {
//   static const bookUrl = "https://192.168.21.240:5001/api/books";
//   static Future<List<Book>> getBooks() async {
//     try {
//       final response = await http.get(Uri.parse(bookUrl));
//       if (response.statusCode == 200) {
//         final List<dynamic> jsonlist = jsonDecode(response.body);
//         return jsonlist.map((e) => Book.fromJson(e)).toList();
//       } else {
//         throw Exception("Faild to load books");
//       }
//     } catch (e) {
//       throw Exception(e);
//     }
//   }
// }
