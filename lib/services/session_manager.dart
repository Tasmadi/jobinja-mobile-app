import '../models/user.dart';

class SessionManager {
  static final SessionManager instance = SessionManager();

  User? currentUser;
  String? token;

  bool get isLoggedIn {
    return currentUser != null && token != null && token!.isNotEmpty;
  }

  Future<void> load() async {}

  Future<void> save({
    required User user,
    required String token,
  }) async {
    currentUser = user;
    this.token = token;
  }

  Future<void> clear() async {
    currentUser = null;
    token = null;
  }
}
