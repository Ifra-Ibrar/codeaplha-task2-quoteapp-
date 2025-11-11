import 'dart:convert';
import 'package:http/http.dart' as http;

class QuoteService {
  static Future<Map<String, String>> fetchQuote() async {
    final url = Uri.parse('https://zenquotes.io/api/random');

    final res = await http.get(url);

    if (res.statusCode == 200) {
      final data = json.decode(res.body)[0];
      return {'quote': data['q'], 'author': data['a']};
    } else {
      throw Exception('Failed to load quote');
    }
  }
}
