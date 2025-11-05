import 'package:flutter/material.dart';
import 'package:test_project/model/auth_model.dart';
import 'package:test_project/repository/auth_repo.dart';
import 'package:test_project/service/secure_storage_service.dart';

class LoginViewModel extends ChangeNotifier {
  final AuthRepository _authRepository;
  final SecureStorageService _secureStorageService;

  LoginViewModel(this._authRepository, this._secureStorageService);

  bool _isLoading = false;
  bool get isLoading => _isLoading;
  bool _isVisible = true;
  bool get isVisible => _isVisible;
  void toggleVisibility() {
    _isVisible = !_isVisible;
    notifyListeners();
  }

  Future<AuthModel?> login({
    required String email,
    required String password,
    required String role,
  }) async {
    _isLoading = true;
    notifyListeners();

    try {
      final response = await _authRepository.login(
        email: email,
        password: password,
        role: role,
      );

      await _secureStorageService.writeKeyValue(
        SecureStorageKey.token,
        response.data.token,
      );
      await _secureStorageService.writeKeyValue(
        SecureStorageKey.id,
        response.data.user.id,
      );

      return response;
    } catch (e) {
      debugPrint('Login error: $e');
      return null;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
