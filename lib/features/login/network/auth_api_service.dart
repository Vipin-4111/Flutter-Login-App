class AuthApiService {
  Future<bool> login(String username, String password) async {
    await Future.delayed(const Duration(seconds: 2));

    if (username == "admin" && password == "1234") {
      return true;
    } else {
      throw Exception("Invalid credentials");
    }
  }
}