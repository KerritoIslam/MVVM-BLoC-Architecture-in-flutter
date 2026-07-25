import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiClient {
  Future<List<Map<String, dynamic>>> fetchItems() async {
    final response = await http.get(
      Uri.parse('https://jsonplaceholder.typicode.com/users'),
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body);
      return data.cast<Map<String, dynamic>>();
    } else {
      throw Exception('Failed to load items');
    }
  }
}
