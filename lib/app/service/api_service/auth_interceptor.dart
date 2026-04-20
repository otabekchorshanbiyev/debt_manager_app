import 'package:debt_manager_app/app/local_storage/token_storage.dart';
import 'package:dio/dio.dart';

class AuthInterceptor extends Interceptor {
  final TokenStorage _storage = TokenStorage();
  final Dio _dio;
  bool _isRefreshing = false;

  AuthInterceptor(this._dio);

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final token = await _storage.getAccessToken();
    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    if (err.response?.statusCode == 401 && !_isRefreshing) {
      _isRefreshing = true;

      final refreshToken = await _storage.getRefreshToken();
      if (refreshToken == null) {
        _isRefreshing = false;
        return handler.next(err);
      }

      try {
        // Refresh token request
        final response = await _dio.post(
          'auth/refresh',
          data: {'refreshToken': refreshToken},
        );

        final newAccess = response.data['accessToken'];
        final newRefresh = response.data['refreshToken'];
        final user = response.data['user'];

        await _storage.saveTokens(access: newAccess, refresh: newRefresh);

        print('User after refresh: $user'); // optional

        _isRefreshing = false;

        // Retry original request
        final requestOptions = err.requestOptions;
        requestOptions.headers['Authorization'] = 'Bearer $newAccess';
        final clonedResponse = await _dio.fetch(requestOptions);

        return handler.resolve(clonedResponse);
      } catch (e) {
        _isRefreshing = false;
        await _storage.clear();
        return handler.next(err);
      }
    }

    handler.next(err);
  }
}
