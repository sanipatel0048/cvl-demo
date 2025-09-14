/* -- LIST OF Constants used in APIs -- */

import 'package:dio/dio.dart' as dio;
import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';
import 'package:go_router/go_router.dart';

import '../../routes/router.dart';
import '../../routes/routes.dart';
import '../popups/loaders.dart';

/// Localhost
/*const String baseUrl = "http://192.168.1.4:3879/api";
const String fileUrl = "http://192.168.1.4:3879";*/

/// static host
const String baseUrl = "http://43.251.72.119:3879/api";
const String fileUrl = "http://43.251.72.119:3879";

dio.Options dioOptions = dio.Options(
  headers: {'Content-type': 'application/json', 'Accept': 'application/json'},
);

dio.Options dioAuthOptions(String token) {
  return dio.Options(
    headers: {
      'Content-type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer $token',
    },
  );
}

void clearStackAndNavigate(BuildContext context, String path) {
  while (GoRouter.of(context).canPop()) {
    GoRouter.of(context).pop();
  }

  GoRouter.of(context).pushReplacement(path);
}

void logout() {
  Loaders.successSnackBar(
    title: 'Logged Out',
    message: 'You have been logged out successfully.',
  );
  final localStorage = GetStorage();
  localStorage.remove('token');
  localStorage.remove('userId');
  localStorage.remove('userType');
  router.pushReplacement(Routes.login);
}
