import 'dart:convert';

import 'package:http/http.dart';
import 'package:http/http.dart' as http;
import 'package:test_smt/CODE/tooo/model/auth_session.dart';
import 'package:test_smt/CODE/tooo/model/user.dart';

class AuthenticationService {
  static AuthenticationService instance = AuthenticationService();

  AuthSession? session;

  bool get isLoggedIn => session != null;

  Future<void> login({required String name, required String password}) async {
    final Uri baseUri = Uri.parse("http://localhost:3000");
    final Uri loginUrl = baseUri.replace(path: "login");

    // 1- Create the JSON body with the name and password
    Map<String, dynamic> body = {"name": name, "password": password};

    // 2- Fetch the POST/login
    Response response = await http.post(
      loginUrl,
      headers: {"content-type": "application/json"},
      body: jsonEncode(body),
    );

    // 3- Decode the json
    Map<String, dynamic> json = jsonDecode(response.body);

    // 4 - If failed, throw a AuthException
    if (response.statusCode != 200) {
      throw AuthException("no wifi");
    }

    // 5 -  Get the token
    String token = json["token"];

    // 5 -  Get the user
    User user = User.fromJSon(json["user"]);

    // 6 - Update the session
    AuthSession authSession = AuthSession(token: token, user: user);
    session = authSession;
  }
}

class AuthException implements Exception {
  final String message;

  AuthException(this.message);
  @override
  String toString() {
    return message;
  }
}

//eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjEsIm5hbWUiOiJqb2huIiwicm9sZSI6InN0dWRlbnQiLCJpYXQiOjE3ODQwOTMyMzIsImV4cCI6MTc4NDA5NjgzMn0.m2AnUNkFKsDXwUTqurLvMySsgNCRq5dUfiGnGS6e-X8

void main() async {
  final Uri baseUri = Uri.parse("http://localhost:3000");
  final Uri loginUrl = baseUri.replace(path: "login");

  Response response = await http.post(
    loginUrl,
    headers: {"content-type": "application/json"},
    body: jsonEncode({"name": "john", "password": "1234"}),
  );
  Map<String, dynamic> json = jsonDecode(response.body);

  String token = json["token"];
  print(token);
  if (response.statusCode != 200) {
    throw AuthException("no wifi");
  }

  User user = User.fromJSon(json["user"]);
  AuthSession authSession = AuthSession(token: token, user: user);
  print(authSession);
}
