import 'package:dio/dio.dart';
import 'package:otlob/core/networking/error_model.dart';

class ApiErrorHandeler {
  static String handleError(DioException e) {
    if (e.type case DioExceptionType.badResponse) {
      print('Status Code: ${e.response?.statusCode}');
      switch (e.response?.statusCode) {
        case 400:
        case 401:
        case 403:
        case 404:
        case 422:
          if (e.response?.data != null) {
            ErrorModel errorModel = ErrorModel.fromJson(e.response!.data);
            String errorMessage = '';
            for (var error in errorModel.errors) {
              errorMessage += '$error\n';
            }
            return errorMessage.trim();
          }
          return 'Bad request';
        case 500:
          return 'Internal Server Error';
      }

      if (e.response?.data != null) {
        ErrorModel errorModel = ErrorModel.fromJson(e.response!.data);
        String errorMessage = '';
        for (var error in errorModel.errors) {
          errorMessage += '$error\n';
        }
        return errorMessage.trim();
      }
      return 'Something went wrong. Please try again.';
    } else if (e.type case DioExceptionType.connectionTimeout) {
      return 'Connection timed out. Please try again later.';
    } else if (e.type case DioExceptionType.receiveTimeout) {
      return 'Connection timed out. Please try again later.';
    } else if (e.type case DioExceptionType.sendTimeout) {
      return 'Connection timed out. Please try again later.';
    } else if (e.type case DioExceptionType.unknown) {
      return 'An unexpected error occurred. Please try again later.';
    } else if (e.type case DioExceptionType.cancel) {
      return 'Request was cancelled. Please try again later.';
    }
    return 'An unexpected error occurred. Please try again later.';
  }
}
