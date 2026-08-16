import 'dart:convert';
import 'package:http/http.dart' as http;
import '../constants/api_endpoints.dart';

class ApiClient {
  final http.Client _client;

  ApiClient({http.Client? client}) : _client = client ?? http.Client();

  Map<String, String> get _headers => {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };

  Future<http.Response> get(String path, {Map<String, dynamic>? queryParameters}) async {
    try {
      final uri = _buildUri(path, queryParameters);
      final response = await _client
          .get(uri, headers: _headers)
          .timeout(const Duration(seconds: 20));
      return _handleResponse(response);
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<http.Response> post(String path, {Map<String, dynamic>? body}) async {
    try {
      final uri = _buildUri(path, null);
      final response = await _client
          .post(uri, headers: _headers, body: body != null ? jsonEncode(body) : null)
          .timeout(const Duration(seconds: 20));
      return _handleResponse(response);
    } catch (e) {
      throw _handleError(e);
    }
  }

  Uri _buildUri(String path, Map<String, dynamic>? queryParameters) {
    final base = ApiEndpoints.baseUrl;
    final fullUrl = base.endsWith('/') && path.startsWith('/')
        ? '$base${path.substring(1)}'
        : '$base$path';
    return Uri.parse(fullUrl).replace(
      queryParameters: queryParameters?.map((k, v) => MapEntry(k, v.toString())),
    );
  }

  http.Response _handleResponse(http.Response response) {
    if (response.statusCode >= 200 && response.statusCode < 300) {
      return response;
    }
    throw HttpException(
      statusCode: response.statusCode,
      message: _getErrorMessage(response.statusCode),
    );
  }

  String _handleError(dynamic error) {
    if (error is HttpException) return error.message;
    if (error.toString().contains('TimeoutException')) {
      return 'কানেকশন টাইমআউট হয়েছে';
    }
    if (error.toString().contains('SocketException')) {
      return 'ইন্টারনেট কানেকশন নেই';
    }
    return 'কিছু ভুল হয়েছে';
  }

  String _getErrorMessage(int statusCode) {
    switch (statusCode) {
      case 401: return 'আনঅথরাইজড';
      case 404: return 'ডাটা পাওয়া যায়নি';
      case 500: return 'সার্ভার এরর';
      default: return 'সার্ভার এরর: $statusCode';
    }
  }

  void dispose() => _client.close();
}

class HttpException implements Exception {
  final int statusCode;
  final String message;
  HttpException({required this.statusCode, required this.message});
  @override
  String toString() => message;
}