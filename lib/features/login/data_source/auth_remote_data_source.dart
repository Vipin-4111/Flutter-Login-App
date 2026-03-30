import '../network/auth_api_service.dart';

class AuthRemoteDataSource {
  final AuthApiService api;

  AuthRemoteDataSource(this.api);

  Future<bool> login(String username, String password) {
    return api.login(username, password);
  }
}