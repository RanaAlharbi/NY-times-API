import 'dart:io';

import 'package:dio/dio.dart';

class CatchErrorResponse {
  String? _message;

  CatchErrorResponse({required dynamic error}) {
    if (error.runtimeType == DioException) {
      _handlerDioException(error: error);
    }
  }

  // Handler for DioException
  // Checks for different types of errors and handel it
  _handlerDioException({required DioException error}) {
    if (error.error != null) {
      if (error.error.runtimeType == SocketException) {
        _handlerSocketException(error: error.error as SocketException);
      }
    } else if (error.response?.data != null) {
      // Handle API response errors
      if (error.response?.data is Map) {
        if (error.response?.data["fault"] != null) {
          // NYT API fault response
          _message = _messageResponse[error.response?.data["fault"]["faultstring"]]
              ?? error.response?.data["fault"]["faultstring"];
        } else if (error.response?.data["message"] != null) {
          _message = error.response?.data["message"];
        } else {
          _message = "Error loading articles";
        }
      } else {
        _message = "Error loading articles";
      }
    } else if (error.type == DioExceptionType.connectionTimeout) {
      _message = "Connection timeout. Please try again";
    } else if (error.type == DioExceptionType.receiveTimeout) {
      _message = "Server response timeout. Please try again";
    } else if (error.type == DioExceptionType.badResponse) {
      _message = "Failed to load articles. Please try again";
    } else {
      _message = "There is error not caught";
    }
  }

  // Handler for SocketException
  // Handles network connectivity issues
  _handlerSocketException({required SocketException error}) {
    _message = _messageResponse[error.message] ?? "There's no connection with the internet";
  }

  // Rethrows the exception with a formatted message
  rethrowException() {
    return FormatException("$_message");
  }
  // Get the error message
  String? get message => _message;

  // Map of common error messages
  final Map<String, String> _messageResponse = {
    // Socket exceptions
    "Failed host lookup: 'api.nytimes.com'": "There's no connection with the internet",
    "Network is unreachable": "There's no connection with the internet",
    "Connection refused": "Unable to connect to server",

    // NYT API specific errors
    "Invalid authentication credentials": "API key is invalid",
    "Rate limit exceeded": "Too many requests. Please try again later",
    "API key not found": "API key is missing or invalid",
    "Rate limit quota violation. Quota limit  exceeded. Identifier : cf5ef5f8-19a4-43e9-b582-73aa68b5efe8": "Too many requests. Please slow down and try again later",

    // General errors
    "404": "Articles not found",
    "500": "Server error. Please try again later",
  };
}
