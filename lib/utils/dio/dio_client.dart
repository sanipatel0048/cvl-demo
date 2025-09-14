import 'package:dio/dio.dart';
import 'package:get_storage/get_storage.dart';

import '../constants/api_constants.dart';
import '../exceptions/dio_error_handler.dart';

class DioHelper {
  static final localStorage = GetStorage();

  static final Dio _dio = Dio(
    BaseOptions(
      baseUrl: baseUrl,
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    ),
  );

  static final Dio _dioAuth = Dio(
    BaseOptions(
      baseUrl: baseUrl,
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization': 'Bearer ${localStorage.read('token')}',
      },
    ),
  );

  static final Dio _dioAuthFile = Dio(
    BaseOptions(
      baseUrl: baseUrl,
      headers: {
        'Content-Type': 'multipart/form-data',
        'Authorization': 'Bearer ${localStorage.read('token')}',
      },
    ),
  );

  // GET WITH AUTH
  static Future<Map<String, dynamic>> getWithAuth(
    String endpoint, {
    Map<String, dynamic>? queryParams,
  }) async {
    try {
      final response = await _dioAuth.get(
        endpoint,
        queryParameters: queryParams,
      );
      return _handleResponse(response);
    } on DioException catch (e) {
      await DioErrorHandler.handleDioError(e);
      rethrow;
    }
  }

  // GET
  static Future<Map<String, dynamic>> get(
    String endpoint, {
    Map<String, dynamic>? queryParams,
  }) async {
    try {
      final response = await _dio.get(endpoint, queryParameters: queryParams);
      return _handleResponse(response);
    } on DioException catch (e) {
      await DioErrorHandler.handleDioError(e);
      rethrow;
    }
  }

  // POST WITH AUTH
  static Future<Map<String, dynamic>> postWithAuth(
    String endpoint,
    dynamic data,
  ) async {
    try {
      final response = await _dioAuth.post(endpoint, data: data);
      return _handleResponse(response);
    } on DioException catch (e) {
      await DioErrorHandler.handleDioError(e);
      rethrow;
    }
  }

  static Future<Map<String, dynamic>> postUploadWithAuth(
    String endpoint,
    dynamic data,
  ) async {
    try {
      final response = await _dioAuthFile.post(
        endpoint,
        data: data,
       // onSendProgress: onSendProgress,
      );
      return _handleResponse(response);
    } on DioException catch (e) {
      await DioErrorHandler.handleDioError(e);
      rethrow;
    }
  }

  // POST
  static Future<Map<String, dynamic>> post(
    String endpoint,
    dynamic data,
  ) async {
    try {
      final response = await _dio.post(endpoint, data: data);
      return _handleResponse(response);
    } on DioException catch (e) {
      await DioErrorHandler.handleDioError(e);
      rethrow;
    }
  }

  // PUT WITH AUTH
  static Future<Map<String, dynamic>> putWithAuth(
    String endpoint,
    dynamic data,
  ) async {
    try {
      final response = await _dioAuth.put(endpoint, data: data);
      return _handleResponse(response);
    } on DioException catch (e) {
      await DioErrorHandler.handleDioError(e);
      rethrow;
    }
  }

  // PUT
  static Future<Map<String, dynamic>> put(String endpoint, dynamic data) async {
    try {
      final response = await _dio.put(endpoint, data: data);
      return _handleResponse(response);
    } on DioException catch (e) {
      await DioErrorHandler.handleDioError(e);
      rethrow;
    }
  }

  // DELETE WITH AUTH
  static Future<Map<String, dynamic>> deleteWithAuth(String endpoint) async {
    try {
      final response = await _dioAuth.delete(endpoint);
      return _handleResponse(response);
    } on DioException catch (e) {
      await DioErrorHandler.handleDioError(e);
      rethrow;
    }
  }

  // DELETE
  static Future<Map<String, dynamic>> delete(String endpoint) async {
    try {
      final response = await _dio.delete(endpoint);
      return _handleResponse(response);
    } on DioException catch (e) {
      await DioErrorHandler.handleDioError(e);
      rethrow;
    }
  }

  // Handle the response
  static Map<String, dynamic> _handleResponse(Response response) {
    if (response.statusCode == 200 || response.statusCode == 201) {
      return response.data is Map
          ? response.data
          : {'data': response.data}; // Fallback
    } else {
      throw Exception('Failed to load data: ${response.statusCode}');
    }
  }
}
