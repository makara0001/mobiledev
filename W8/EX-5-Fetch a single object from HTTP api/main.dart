import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:http/http.dart';

void main() async {
  Uri url = Uri.parse('https://jsonplaceholder.typicode.com/users/1');

  // 1- Get the request response
  Response response = await http.get(url);

  // 2- Check the response status
  if (response.statusCode != 200) {
    throw Exception('Failed to fetch user (HTTP ${response.statusCode})');
  }

  // 3- Parse the response
  Map<String, dynamic> json = jsonDecode(response.body);

  User user = User.fromJson(json);
  print(user);
}

class User {
  final String name;
  final String email;
  final String phone;

  User({required this.name, required this.email, required this.phone});

  static User fromJson(Map<String, dynamic> json) {
    const String nameKey = 'name';
    const String emailKey = 'email';
    const String phoneKey = 'phone';

    assert(json[nameKey] is String);
    assert(json[emailKey] is String);
    assert(json[phoneKey] is String);

    String name = json[nameKey];
    String email = json[emailKey];
    String phone = json[phoneKey];

    return User(name: name, email: email, phone: phone);
  }

  @override
  String toString() {
    return "User $name - email: $email, phone: $phone";
  }
}
