import 'package:debt_manager_app/app/local_storage/local_storage.dart';
import 'package:debt_manager_app/app/local_storage/token_storage.dart';
import 'package:debt_manager_app/data/request/login_request.dart';
import 'package:debt_manager_app/data/response/login_response.dart';
import 'package:debt_manager_app/domain/auth_repository.dart';

import '../../app/service/api_service/api_service.dart';

class AuthRepositoryImpl extends AuthRepository {
  final ApiService _api = ApiService();
  final TokenStorage _storage = TokenStorage();
  final LocalStorage _localStorage = LocalStorage();
  @override
  Future<LoginResponse> logIn(LoginRequest request) async {
    try {
      final response = await _api.dio.post(
        'auth/login',
        data: request.toJson(),
      );

      final loginResponse = LoginResponse.fromJson(response.data);
      await _storage.saveTokens(
        access: loginResponse.accessToken,
        refresh: loginResponse.refreshToken,
      );
      await _localStorage.saveUserData(loginResponse.user);

      return loginResponse;
    } catch (e) {
      throw Exception('Login failed: $e');
    }
  }
}
