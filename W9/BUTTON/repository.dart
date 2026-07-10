import 'dart:convert';
import 'package:http/http.dart' as http;
import 'status.dart';

class ButtonRepository {
  final String baseUrl ='https://w9-test-default-rtdb.asia-southeast1.firebasedatabase.app/.json';

  Future<ButtonStatus> getButtonStatus() async {
    try {
      final response = await http.get(Uri.parse(baseUrl));
      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        return ButtonStatus.fromJson(data);
      } else {
        throw Exception('Server error: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Network communication failure');
    }
  }

  Future<void> updateButtonStatus(bool isSelected) async {
    try {
      final response = await http.patch(Uri.parse(baseUrl),
        body: json.encode({'selected': isSelected}),
      );
      if (response.statusCode != 200) {
        throw Exception('Failed to update remote state');
      }
    } catch (e) {
      throw Exception('Network sync failure');
    }
  }
}
