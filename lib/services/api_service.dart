import 'dart:convert';

import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = 'http://ubtapi.dcubeitsolution.com';

  static Uri _uri(String path) => Uri.parse('$baseUrl/$path');

  static String _extractErrorMessage(http.Response response, String fallback) {
    if (response.body.isEmpty) return fallback;

    try {
      final decoded = jsonDecode(response.body);
      if (decoded is Map<String, dynamic>) {
        final message = decoded['Message'] ??
            decoded['message'] ??
            decoded['error_description'];
        if (message is String && message.trim().isNotEmpty) {
          return message;
        }

        final modelState = decoded['ModelState'];
        if (modelState is Map<String, dynamic>) {
          final errors = modelState.values
              .whereType<List>()
              .expand((list) => list)
              .whereType<String>()
              .where((e) => e.trim().isNotEmpty)
              .toList();

          if (errors.isNotEmpty) {
            return errors.join(' ');
          }
        }

        return decoded.toString();
      }
      if (decoded is String && decoded.trim().isNotEmpty) {
        return decoded;
      }
    } catch (_) {
      final trimmed = response.body.trim();
      if (trimmed.isNotEmpty) {
        return trimmed;
      }
    }

    return fallback;
  }

  static Future<Map<String, dynamic>> login({
    required String username,
    required String password,
  }) async {
    final response = await http.post(
      _uri('api/LoginAPI'),
      headers: {
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'username': username,
        'password': password,
      }),
    );

    if (response.statusCode == 200) {
      final decoded = jsonDecode(response.body) as Map<String, dynamic>;
      return {
        'success': true,
        ...decoded,
      };
    }

    throw Exception(_extractErrorMessage(response, 'Login failed'));
  }

  static Future<Map<String, dynamic>> register({
    required String email,
    required String password,
  }) async {
    final response = await http.post(
      _uri('api/Account/Register'),
      headers: {
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'Email': email,
        'Password': password,
        'ConfirmPassword': password,
      }),
    );

    if (response.statusCode == 200 || response.statusCode == 204) {
      if (response.body.isEmpty) {
        return {
          'success': true,
          'message': 'Registration successful',
        };
      }

      final decoded = jsonDecode(response.body);
      if (decoded is Map<String, dynamic>) {
        return {
          'success': true,
          ...decoded,
        };
      }

      return {
        'success': true,
        'message': 'Registration successful',
      };
    }

    return {
      'success': false,
      'message': _extractErrorMessage(
        response,
        'Registration failed: ${response.statusCode}',
      ),
    };
  }

  static Future<Map<String, dynamic>> getRequest(String endpoint) async {
    final response = await http.get(
      _uri(endpoint),
      headers: {
        'Content-Type': 'application/json',
      },
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('GET request failed: ${response.statusCode}');
    }
  }

  static Future<Map<String, dynamic>> postRequest(
    String endpoint,
    Map<String, dynamic> body,
  ) async {
    final response = await http.post(
      _uri(endpoint),
      headers: {
        'Content-Type': 'application/json',
      },
      body: jsonEncode(body),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('POST request failed: ${response.statusCode}');
    }
  }
}
