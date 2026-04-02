import 'package:dio/dio.dart';

class ApiException implements Exception {
  final String message;
  final int? statusCode;

  ApiException(this.message, {this.statusCode});

  factory ApiException.fromDioError(DioException error) {
    if (error.response != null) {
      final statusCode = error.response?.statusCode;
      final data = error.response?.data;

      if (data is Map && data['message'] != null) {
        return ApiException(
          data['message'],
          statusCode: statusCode,
        );
      }

      switch (statusCode) {
        case 400:
          return ApiException('Bad request', statusCode: 400);
        case 401:
          return ApiException('Unauthorized access', statusCode: 401);
        case 403:
          return ApiException('Access forbidden', statusCode: 403);
        case 404:
          return ApiException('Resource not found', statusCode: 404);
        case 408:
          return ApiException('Request timeout', statusCode: 408);
        case 500:
          return ApiException('Internal server error', statusCode: 500);
        case 502:
          return ApiException('Bad gateway', statusCode: 502);
        case 503:
          return ApiException('Service unavailable', statusCode: 503);
        default:
          return ApiException(
            'Unexpected server error',
            statusCode: statusCode,
          );
      }
    }

    switch (error.type) {
      case DioExceptionType.connectionTimeout:
        return ApiException('Connection timeout');
      case DioExceptionType.sendTimeout:
        return ApiException('Request send timeout');
      case DioExceptionType.receiveTimeout:
        return ApiException('Response timeout');
      case DioExceptionType.cancel:
        return ApiException('Request cancelled');
      case DioExceptionType.connectionError:
        return ApiException('No internet connection');
      case DioExceptionType.badCertificate:
        return ApiException('Invalid SSL certificate');
      case DioExceptionType.unknown:
      default:
        return ApiException('Unexpected error occurred');
    }
  }

  @override
  String toString() => message;
}
