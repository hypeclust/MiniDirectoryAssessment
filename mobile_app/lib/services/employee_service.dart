import 'dart:convert';

import 'package:http/http.dart' as http;

import '../config/api_config.dart';
import '../models/employee.dart';

class EmployeeService {
  const EmployeeService(this._client);

  final http.Client _client;

  Future<List<Employee>> fetchEmployees() async {
    try {
      // Validate API config
      if (!ApiConfig.isValid) {
        throw EmployeeApiException(
          'Invalid API configuration. Please check API_BASE_URL.',
        );
      }

      final baseUrl = ApiConfig.baseUrl;
      final uri = Uri.parse('$baseUrl/api/employees');
      
      // Debug: Print the full URL being requested
      print('Fetching employees from: $uri');
      
      // Make request with timeout
      final response = await _client
          .get(uri)
          .timeout(
            const Duration(seconds: 10),
            onTimeout: () {
              throw EmployeeApiException(
                'Connection timeout. Please check your network connection and ensure the API server is running.',
              );
            },
          );

      // Handle HTTP errors
      if (response.statusCode != 200) {
        throw EmployeeApiException(
          _getErrorMessage(response.statusCode),
        );
      }

      // Parse JSON with error handling
      try {
        final List<dynamic> payload = jsonDecode(response.body) as List<dynamic>;
        return payload
            .map((entry) => Employee.fromJson(entry as Map<String, dynamic>))
            .toList();
      } catch (e) {
        throw EmployeeApiException(
          'Failed to parse server response. Please try again later.',
        );
      }
    } on EmployeeApiException {
      rethrow;
    } on FormatException catch (e) {
      throw EmployeeApiException(
        'Invalid response format from server: ${e.message}',
      );
    } catch (e) {
      // Handle network errors (connection refused, no internet, etc.)
      final errorMessage = e.toString().toLowerCase();
      if (errorMessage.contains('failed host lookup') ||
          errorMessage.contains('network is unreachable') ||
          errorMessage.contains('connection refused')) {
        throw EmployeeApiException(
          'Cannot connect to server. Please check:\n'
          '• Your network connection\n'
          '• The API server is running\n'
          '• The API_BASE_URL is correct (currently: ${ApiConfig.baseUrl})',
        );
      }
      throw EmployeeApiException(
        'An unexpected error occurred: ${e.toString()}',
      );
    }
  }

  String _getErrorMessage(int statusCode) {
    switch (statusCode) {
      case 400:
        return 'Bad request. Please check the API configuration.';
      case 401:
        return 'Unauthorized access.';
      case 403:
        return 'Access forbidden.';
      case 404:
        return 'API endpoint not found. Please check the server configuration.';
      case 500:
        return 'Server error. Please try again later.';
      case 503:
        return 'Service unavailable. The server may be temporarily down.';
      default:
        return 'Failed to load employees (HTTP $statusCode).';
    }
  }

  Future<Employee> createEmployee(Employee employee) async {
    try {
      if (!ApiConfig.isValid) {
        throw EmployeeApiException(
          'Invalid API configuration. Please check API_BASE_URL.',
        );
      }

      final baseUrl = ApiConfig.baseUrl;
      final uri = Uri.parse('$baseUrl/api/employees');
      
      print('Creating employee at: $uri');
      
      final response = await _client
          .post(
            uri,
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({
              'name': employee.name,
              'role': employee.role,
              'email': employee.email,
              'photoUrl': employee.photoUrl,
            }),
          )
          .timeout(
            const Duration(seconds: 10),
            onTimeout: () {
              throw EmployeeApiException(
                'Connection timeout. Please check your network connection.',
              );
            },
          );

      if (response.statusCode == 201) {
        final Map<String, dynamic> payload = jsonDecode(response.body) as Map<String, dynamic>;
        return Employee.fromJson(payload);
      } else if (response.statusCode == 400) {
        final errorBody = jsonDecode(response.body) as Map<String, dynamic>;
        throw EmployeeApiException(errorBody['error'] as String? ?? 'Invalid request');
      } else {
        throw EmployeeApiException(
          _getErrorMessage(response.statusCode),
        );
      }
    } on EmployeeApiException {
      rethrow;
    } catch (e) {
      final errorMessage = e.toString().toLowerCase();
      if (errorMessage.contains('failed host lookup') ||
          errorMessage.contains('network is unreachable') ||
          errorMessage.contains('connection refused')) {
        throw EmployeeApiException(
          'Cannot connect to server. Please check your network connection.',
        );
      }
      throw EmployeeApiException(
        'Failed to create employee: ${e.toString()}',
      );
    }
  }
}

class EmployeeApiException implements Exception {
  EmployeeApiException(this.message);

  final String message;

  @override
  String toString() => message;
}



