import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

import '../constants/api_constants.dart';
import '../error/app_exception.dart';

class ApiClient {
  Future<dynamic> get(String path) async {
    final url = Uri.parse('${ApiEndpoints.baseUrl}$path');

    try {
      final response = await http.get(url).timeout(const Duration(seconds: 15));

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      }
      throw AppException.fromStatusCode(response.statusCode);
    } on SocketException {
      throw const AppException(
        'No internet connection.',
        isConnectionError: true,
      );
    } on TimeoutException {
      throw const AppException(
        'Connection timed out. Please try again.',
        isConnectionError: true,
      );
    }
  }
}
