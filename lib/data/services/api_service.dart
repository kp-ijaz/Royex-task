import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:royextask/core/constants/app_endpoints.dart';
import 'package:royextask/data/models/filter_model.dart';
import 'package:royextask/data/models/user_model.dart';

class ApiService {
  static Future<Map<String, dynamic>> register(UserModel user) async {
    try {
      final requestBody = jsonEncode(user.toRegisterJson());

      final response = await http.post(
        Uri.parse(AppEndpoints.register),
        headers: {'Content-Type': 'application/json'},
        body: requestBody,
      );

      return {
        'success': response.statusCode == 200,
        'data': jsonDecode(response.body),
        'statusCode': response.statusCode,
      };
    } catch (e) {
      return {'success': false, 'error': e.toString()};
    }
  }

  static Future<Map<String, dynamic>> login(UserModel user) async {
    try {
      final requestBody = jsonEncode(user.toLoginJson());

      final response = await http.post(
        Uri.parse(AppEndpoints.login),
        headers: {'Content-Type': 'application/json'},
        body: requestBody,
      );

      return {
        'success': response.statusCode == 200,
        'data': jsonDecode(response.body),
        'statusCode': response.statusCode,
      };
    } catch (e) {
      return {'success': false, 'error': e.toString()};
    }
  }

  static Future<Map<String, dynamic>> getFilterDetails(
    FilterModel filter,
  ) async {
    try {
      final requestBody = jsonEncode(filter.toJson());

      final response = await http.post(
        Uri.parse(AppEndpoints.getFilterDetails),
        headers: {'Content-Type': 'application/json'},
        body: requestBody,
      );

      return {
        'success': response.statusCode == 200,
        'data': response.statusCode == 200 ? jsonDecode(response.body) : null,
        'statusCode': response.statusCode,
      };
    } catch (e) {
      return {'success': false, 'error': e.toString()};
    }
  }
}
