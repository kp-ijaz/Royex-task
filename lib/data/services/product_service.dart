import 'dart:convert';
import 'package:http/http.dart' as http;

class ProductService {
  static const String baseUrl =
      'https://iconiccollectors.r-y-x.net/api/products';

  static Future<Map<String, dynamic>> getFilterDetails({
    String? keyword,
    List<int>? categoryIds,
    int? memberId,
    List<String>? productSizes,
    int? priceFrom,
    int? priceTo,
    String? lang,
    String? sort,
    int? pageSize,
    int? pageCount,
  }) async {
    try {
      final requestBody = {
        "keyword": keyword ?? "",
        "CategoryIds": categoryIds ?? [],
        "memberId": memberId ?? 0,
        "productSize": productSizes ?? [],
        "priceFrom": priceFrom ?? 0,
        "priceTo": priceTo ?? 0,
        "lang": lang ?? "",
        "pageSize": pageSize ?? 20,
        "pageCount": pageCount ?? 1,
        "sort": sort ?? "",
      };

      final response = await http
          .post(
            Uri.parse('$baseUrl/getFilterDetails'),
            headers: {
              'Content-Type': 'application/json',
              'Accept': 'application/json',
            },
            body: jsonEncode(requestBody),
          )
          .timeout(
            Duration(seconds: 30),
            onTimeout: () {
              throw Exception('Request timeout');
            },
          );

      if (response.statusCode == 200) {
        final decodedData = jsonDecode(response.body);
        return {
          'success': true,
          'data': decodedData,
          'statusCode': response.statusCode,
        };
      } else {
        return {
          'success': false,
          'error': 'Server error: ${response.statusCode}',
          'statusCode': response.statusCode,
        };
      }
    } catch (e) {
      return {'success': false, 'error': 'Connection error: ${e.toString()}'};
    }
  }
}
