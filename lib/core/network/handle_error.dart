import 'package:dio/dio.dart';

String handleError(DioException e) {
  if (e.type == DioExceptionType.connectionTimeout) {
    return "Connection timeout. Please check your internet.";
  }

  if (e.type == DioExceptionType.receiveTimeout) {
    return "Server is taking too long to respond.";
  }

  if (e.type == DioExceptionType.badResponse) {
    final statusCode = e.response?.statusCode;

    if (statusCode == 400) {
      return "Bad request. Please check your input.";
    } else if (statusCode == 401) {
      return "Session expired. Please login again.";
    } else if (statusCode == 403) {
      return "You are not allowed to perform this action.";
    } else if (statusCode == 404) {
      return "Requested data not found.";
    } else if (statusCode == 500) {
      return "Server error. Please try again later.";
    }

    return e.response?.data?['message'] ??
        "Something went wrong. Please try again.";
  }

  if (e.type == DioExceptionType.cancel) {
    return "Request cancelled.";
  }

  return "Unexpected error occurred.";
}
