import 'package:dio/dio.dart';

class ApiException implements Exception {
  final String message;

  const ApiException(this.message);

  factory ApiException.fromDioException(
    DioException exception,
  ) {
    switch (exception.type) {
      case DioExceptionType.connectionTimeout:
        return const ApiException(
          'Connection timeout. Please try again.',
        );

      case DioExceptionType.sendTimeout:
        return const ApiException(
          'Request timeout. Please try again.',
        );

      case DioExceptionType.receiveTimeout:
        return const ApiException(
          'Server took too long to respond.',
        );

      case DioExceptionType.connectionError:
        return const ApiException(
          'No internet connection.',
        );

      case DioExceptionType.badResponse:
        final statusCode = exception.response?.statusCode;

        switch (statusCode) {
          case 400:
            return const ApiException(
              'Bad request.',
            );

          case 401:
            return const ApiException(
              'Invalid email or password.',
            );

          case 403:
            return const ApiException(
              'Access denied.',
            );

          case 404:
            return const ApiException(
              'Resource not found.',
            );

          case 500:
            return const ApiException(
              'Internal server error.',
            );

          default:
            return const ApiException(
              'Something went wrong.',
            );
        }

      case DioExceptionType.cancel:
        return const ApiException(
          'Request cancelled.',
        );

      case DioExceptionType.unknown:
      default:
        return const ApiException(
          'Unexpected error occurred.',
        );
    }
  }

  @override
  String toString() => message;
}