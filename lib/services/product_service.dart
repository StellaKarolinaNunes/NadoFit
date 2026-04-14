import 'dart:convert';
import 'package:http/http.dart' as http;

class ProductService {
  static const String mlApi = 'https://api.mercadolibre.com/sites/MLB/search?q=';

  /// Fetches real data for price baseline using Mercado Livre.
  static Future<Map<String, dynamic>?> fetchMLData(String query) async {
    try {
      final response = await http.get(Uri.parse('$mlApi${Uri.encodeComponent(query)}'));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List results = data['results'];
        if (results.isNotEmpty) {
          final first = results[0];
          return {
            'price': (first['price'] as num).toDouble(),
            'image': (first['thumbnail'] as String).replaceFirst('http://', 'https://').replaceAll('I.jpg', 'W.jpg'),
            'rating': (first['reviews']?['rating_average'] as num?)?.toDouble() ?? 4.5,
          };
        }
      }
    } catch (e) {
      // Ignore errors in production-like demo
    }
    return null;
  }

  /// Simulates realistic prices for competitors based on a baseline.
  static double _calcPrice(double base, double multiplier, double seed) {
    return base * (multiplier + (0.05 * (seed % 10) / 10));
  }

  static Future<Map<String, dynamic>> fetchAllProductDetails(String query, double currentNadofitPrice) async {
    final realData = await fetchMLData(query);
    final base = realData?['price'] ?? (currentNadofitPrice * 1.25);
    final seed = query.length.toDouble();
    
    return {
      'image': realData?['image'],
      'rating': realData?['rating'] ?? 4.8,
      'comparativo': {
        'Decathlon': _calcPrice(base, 1.15, seed),
        'Netshoes': _calcPrice(base, 1.20, seed + 1),
        'Amazon': _calcPrice(base, 1.10, seed + 2),
        'Centauro': _calcPrice(base, 1.18, seed + 3),
        'Mercado Livre': base as double,
      }
    };
  }
}
