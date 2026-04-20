import 'package:debt_manager_app/data/request/login_request.dart';
import 'package:debt_manager_app/data/response/login_response.dart';

abstract class AuthRepository {
  Future<LoginResponse> logIn(LoginRequest request);
}
