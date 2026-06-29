import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

class AppException implements Exception {
  final String message;
  final String? prefix;

  AppException(this.message, [this.prefix]);

  @override
  String toString() => '$prefix$message';
}

class NetworkException extends AppException {
  NetworkException(String message) : super(message, 'Network Error: ');
}

class ServerException extends AppException {
  ServerException(String message) : super(message, 'Server Error: ');
}

class DataParsingException extends AppException {
  DataParsingException(String message) : super(message, 'Parsing Error: ');
}

class ErrorHandler {
  static AppException handle(dynamic error) {
    if (error is DioException) {
      switch (error.type) {
        case DioExceptionType.connectionTimeout:
        case DioExceptionType.sendTimeout:
        case DioExceptionType.receiveTimeout:
          return NetworkException('Connection timeout');
        case DioExceptionType.badResponse:
          final statusCode = error.response?.statusCode;
          if (statusCode == 404) return ServerException('Resource not found');
          if (statusCode == 500) return ServerException('Internal server error');
          return ServerException('Error code: $statusCode');
        case DioExceptionType.cancel:
          return NetworkException('Request cancelled');
        case DioExceptionType.connectionError:
          return NetworkException('No internet connection');
        default:
          return NetworkException('Something went wrong');
      }
    }
    
    if (error is TypeError || error is FormatException) {
      debugPrint('Error parsing data: $error');
      return DataParsingException('Failed to process data from server');
    }
    
    return AppException('Unexpected error occurred: $error');
  }
}
