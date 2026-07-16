import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:http/http.dart';

import '../../model/auth_session.dart';
import '../../model/score.dart';
import '../services/auth_service.dart';

class ScoresRepository {
  static ScoresRepository instance = ScoresRepository();

  Future<List<Score>> getSCores() async {
    final Uri baseUri = Uri.parse("http://localhost:3000");
    final Uri scoresUri = baseUri.replace(path: "/scores");

    AuthSession? session = AuthenticationService.instance.session;
    if (session == null) {
      throw Exception("Cannot fetch without authentication");
    }

    // Fetch the GET /scores with the token included in the headers
    Response response = await http.get(
      scoresUri,
      headers: {"authorization": "bearer ${session}"},
    );

    //  If statusCode 200, decode the json body
    if (response.statusCode != 200) {
      throw Exception("hello");
    }

    // Convert the json to the list of scores
    List<dynamic> json = jsonDecode(response.body);

    // Ifd success Return the scores
    List<Score> result = [];
    for (var scores in json) {
      result.add(Score.fromJSon(scores));
    }

    // If no success throw exception

    return result; // fake
  }
}

void main() async {
  final Uri baseUri = Uri.parse("http://localhost:3000");
  final Uri scoreUrl = baseUri.replace(path: "scores");
  String token =
      "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjEsIm5hbWUiOiJqb2huIiwicm9sZSI6InN0dWRlbnQiLCJpYXQiOjE3ODQwOTMyMzIsImV4cCI6MTc4NDA5NjgzMn0.m2AnUNkFKsDXwUTqurLvMySsgNCRq5dUfiGnGS6e-X8";
  Response response = await http.get(
    scoreUrl,
    headers: {"authorization": "bearer ${token}"},
  );
  if (response.statusCode != 200) {
    throw Exception("hello");
  }
  List<dynamic> json = jsonDecode(response.body);

  List<Score> result = [];
  for (var scores in json) {
    result.add(Score.fromJSon(scores));
  }

  print(result);
}
