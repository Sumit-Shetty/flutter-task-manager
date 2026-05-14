import 'dart:convert';
import 'package:http/http.dart' as http;

class QuoteService {
  /// Fetches a random motivational quote.
  ///
  /// Primary: https://api.quotable.io/random
  /// Backup: https://dummyjson.com/quotes/random
  /// Returns a map with keys `"content"` and `"author"`.
  Future<Map<String, String>> fetchQuote() async {
    // Try the primary API (api.quotable.io)
    try {
      final response = await http
          .get(Uri.parse('https://api.quotable.io/random'))
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return {
          'content': data['content'] ?? 'Stay focused.',
          'author': data['author'] ?? 'Unknown',
        };
      }
    } catch (_) {
      // Primary API failed, will try backup
    }

    // Backup API (dummyjson.com) — used when primary is down
    try {
      final response = await http
          .get(Uri.parse('https://dummyjson.com/quotes/random'))
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return {
          'content': data['quote'] ?? 'Stay focused.',
          'author': data['author'] ?? 'Unknown',
        };
      }
    } catch (_) {
      // Backup API also failed
    }

    // All APIs failed — return fallback
    return {
      'content': 'The only way to do great work is to love what you do.',
      'author': 'Steve Jobs',
    };
  }
}
