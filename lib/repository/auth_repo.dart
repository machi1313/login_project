import 'package:dio/dio.dart';
import 'package:test_project/model/auth_model.dart';
import 'package:test_project/service/api_service.dart';

class AuthRepository {
  final ApiService _apiService;

  AuthRepository(this._apiService);
  Future<AuthModel> login({
    required String email,
    required String password,
    required String role,
  }) async {
    try {
      final response = await _apiService.post(
        'user/login',
        body: {"email": email, "password": password, "role": role},
      );

      if (response.statusCode == 200) {
        // ✅ Parse response into model
        return AuthModel.fromJson(response.data);
      } else {
        throw Exception(
          'Login failed with status code: ${response.statusCode}',
        );
      }
    } on DioException catch (e) {
      throw Exception(e.response?.data['message'] ?? e.message);
    }
  }
}
