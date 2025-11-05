import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

class ApiService {
  final Dio _dio;
  final String baseUrl;

  ApiService({required Dio dio, required this.baseUrl}) : _dio = dio {
    _dio.options = BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: const Duration(seconds: 40),
      receiveTimeout: const Duration(seconds: 40),
    );
    if (!kReleaseMode) {
      _dio.interceptors.add(
        LogInterceptor(
          request: true, // Log request details
          requestBody: true, // Log request body
          requestHeader: true, // Log headers
          responseBody: true, // Log response body
          responseHeader: false, // Optional: Log response headers
          error: true, // Log errors
          logPrint: (object) => print(object), // Customize the log printing
        ),
      );
    }
  }


    
  Future<Response> login({
    required String email,
    required String password,
    required String role,
  }) async {
    try {
      final response = await _dio.post(
        '${baseUrl}user/login',
        data: {'email': email, 'password': password, 'role': role},
      );
      return response;
    } catch (e) {
      rethrow;
    }
  }


  Future<Response> get(
    String endpoint, {
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    try {
      final response = await _dio.get(
        endpoint,
        queryParameters: queryParameters,
        options: options,
      );
      return response;
    } catch (e) {
      rethrow;
    }
  }

  // 🔹 Generic POST
  Future<Response> post(
    String endpoint, {
    Map<String, dynamic>? body,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    try {
      final response = await _dio.post(
        endpoint,
        data: body,
        queryParameters: queryParameters,
        options: options,
      );
      return response;
    } catch (e) {
      rethrow;
    }
  }

  // 🔹 Generic PUT
  Future<Response> put(
    String endpoint, {
    Map<String, dynamic>? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    try {
      final response = await _dio.put(
        endpoint,
        data: data,
        queryParameters: queryParameters,
        options: options,
      );
      return response;
    } catch (e) {
      rethrow;
    }
  }

  // 🔹 Generic DELETE
  Future<Response> delete(
    String endpoint, {
    Map<String, dynamic>? body,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    try {
      final response = await _dio.delete(
        endpoint,
        data: body,
        queryParameters: queryParameters,
        options: options,
      );
      return response;
    } catch (e) {
      rethrow;
    }
  }

  // 🔹 Example specific endpoint using the generic method
  // Future<Response> login({
  //   required String email,
  //   required String password,
  //   required String role,
  // }) {
  //   return post(
  //     'user/login',
  //     data: {'email': email, 'password': password, 'role': role},
  //   );
  // }
}
