import '../models/user.dart';
import '../services/service_locator.dart';
import '../services/session_manager.dart';
import '../models/job.dart';

class ProfilePresenter {
  var apiService = ServiceLocator.api;
  var sessionManager = SessionManager.instance;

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

  Future<List<Job>> getAppliedJobs() async {
    final response = await apiService.getAppliedJobs();

    if (response.success && response.data != null) {
      return response.data!;
    }

    return [];
  }
}
