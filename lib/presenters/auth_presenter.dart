import '../models/login_request.dart';
import '../models/signup_request.dart';
import '../services/service_locator.dart';
import '../services/session_manager.dart';
import '../models/user.dart';

class AuthPresenter {
  var apiService = ServiceLocator.api;
  var sessionManager = SessionManager.instance;

  Future<User?> login(LoginRequest loginRequest) async {
    final response = await apiService.login(loginRequest);

    if (response.success && response.data != null) {
      await sessionManager.save(
        user: response.data!,
        token: response.meta?['token']?.toString() ?? 'mock_token',
      );

      return response.data;
    }

    return null;
  }

  Future<User?> signup(SignupRequest signupRequest) async {
    final response = await apiService.signup(signupRequest);

    if (response.success && response.data != null) {
      await sessionManager.save(
        user: response.data!,
        token: response.meta?['token']?.toString() ?? 'mock_token',
      );

      return response.data;
    }

    return null;
  }

  Future<User?> getCurrentUser() async {
    final response = await apiService.getCurrentUser();

    if (response.success) {
      return response.data;
    }

    return null;
  }

  Future<void> logout() async {
    await apiService.logout();
    await sessionManager.clear();
  }
}
