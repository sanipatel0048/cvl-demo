import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';

import '../constants/api_constants.dart';
import '../popups/loaders.dart';

class DioErrorHandler {
  static Future<void> handleDioError(DioException e) async {
    String errorMessage = "Something went wrong";

    if (e.response != null) {
      // Server responded with a status code
      switch (e.response!.statusCode) {
        case 400:
          errorMessage = e.response?.data['msg'] ?? "Bad Request";
          break;
        case 401:
          if (e.response?.data['msg'] == "Access Denied: No Token Provided") {
            errorMessage = "Login Expired";
            logout();
          } else {
            errorMessage = e.response?.data['msg'] ?? "Unauthorized access";
          }
          break;
        case 403:
          if (e.response?.data['msg'] == "Password mismatch") {
            errorMessage = "Login Expired";
            logout();
          } else {
            errorMessage = e.response?.data['msg'] ?? "Forbidden";
          }
          break;
        case 404:
          if (e.response?.data['msg'] == "User not found" ||
              e.response?.data['msg'] == "Invalid token") {
            errorMessage = "Login Expired";
            logout();
          } else {
            errorMessage = e.response?.data['msg'] ?? "Resource not found";
          }
          break;
        case 500:
          errorMessage = e.response?.data['msg'] ?? "Internal Server Error";
          break;
        default:
          errorMessage = e.response?.data['msg'] ?? "Unexpected error occurred";
          break;
      }
      debugPrint(errorMessage);
      if (e.response?.statusCode == 400) {
        if (errorMessage == 'Expense already exists' ||
            errorMessage == 'Document already exists' ||
            errorMessage == 'Bank already exists') {
          Loaders.errorSnackBar(title: 'Error', message: errorMessage);
        }
      }
      if (e.response?.statusCode == 401 || e.response?.statusCode == 404) {
        if (errorMessage == 'Login Expired' ||
            errorMessage == 'Invalid Password' ||
            errorMessage == 'Invalid Username') {
          Loaders.errorSnackBar(title: 'Error', message: errorMessage);
        }
      }
      // Loaders.errorSnackBar(title: 'Error', message: errorMessage);
    } else if (e.type == DioExceptionType.connectionTimeout) {
      // Handle connection timeout
      Loaders.errorSnackBar(
        title: 'Connection Timeout',
        message: 'Please check your internet connection',
      );
    } else {
      if (e.type == DioExceptionType.receiveTimeout) {
        // Handle receive timeout
        Loaders.errorSnackBar(
          title: 'Receive Timeout',
          message: 'Server took too long to respond',
        );
      } else if (e.type == DioExceptionType.unknown) {
        // Handle other
        Loaders.errorSnackBar(
          title: 'Network Error',
          message: 'Unable to connect to the server',
        );
      } else {
        // Unknown error
        Loaders.errorSnackBar(
          title: 'Unknown Error',
          message: 'An unexpected error occurred',
        );
      }
    }
  }
}
