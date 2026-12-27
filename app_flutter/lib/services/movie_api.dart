import 'dart:convert';
import 'package:http/http.dart' as http;

class MovieApi {
  static const String baseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'https://YOUR-VERCEL-DOMAIN.vercel.app',
  );

  static Future<Map<String, dynamic>> get(String path,
      [Map<String, String>? params]) async {
    final uri = Uri.parse('$baseUrl/api/$path').replace(queryParameters: params);
    final response = await http.get(uri).timeout(const Duration(seconds: 22));
    final decoded = jsonDecode(response.body);
    if (decoded is! Map<String, dynamic>) {
      throw Exception('Format respons API tidak valid.');
    }
    if (response.statusCode != 200 || decoded['status'] != true) {
      throw Exception(decoded['error'] ?? 'Permintaan gagal (${response.statusCode}).');
    }
    final data = decoded['data'];
    if (data is Map<String, dynamic>) return data;
    return decoded;
  }

  static Future<List<dynamic>> catalog(String action) async {
    final data = await get(action, {'type': 'all', 'page': '1'});
    return (data['results'] as List?) ?? [];
  }

  static Future<List<dynamic>> search(String query) async {
    final data = await get('search', {'q': query, 'page': '1'});
    return (data['results'] as List?) ?? [];
  }

  static Future<Map<String, dynamic>> detail(String slug) =>
      get('detail/$slug');

  static String image(dynamic item) {
    if (item is! Map) return '';
    return (item['poster_path'] ??
            item['poster'] ??
            item['backdrop_path'] ??
            item['image'] ??
            item['thumbnail'] ??
            '')
        .toString();
  }

  static String title(dynamic item) {
    if (item is! Map) return 'Untitled';
    return (item['title'] ?? item['name'] ?? item['original_title'] ?? 'Untitled')
        .toString();
  }

  static String slug(dynamic item) {
    if (item is! Map) return '';
    return (item['slug'] ?? item['id'] ?? '').toString();
  }
}
