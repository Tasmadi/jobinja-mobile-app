import '../services/service_locator.dart';
import '../models/job.dart';

class JobPresenter {
  var apiService = ServiceLocator.api;

  Future<List<Job>> loadJobs() async {
    final response = await apiService.getJobs();

    return response.data;
  }

  Future<Job?> loadJobById(String id) async {
    final response = await apiService.getJobById(id);

    if (response.success) {
      return response.data;
    }

    return null;
  }

  Future<List<Job>> searchJobs({
    required String keyword,
    required String location,
    required String contractType,
  }) async {
    final response = await apiService.searchJobs(
      keyword: keyword,
      location: location,
      contractType: contractType,
    );

    return response.data;
  }

  Future<bool> applyForJob(String jobId) async {
    final response = await apiService.applyForJob(jobId);

    return response.success;
  }

  Future<Map<String, dynamic>?> getJobsMetadata() async {
    final response = await apiService.getJobsMetadata();

    if (response.success) {
      return response.data;
    }

    return null;
  }

  Future<List<String>> getJobLocations() async {
    final response = await apiService.getJobLocations();

    if (response.success && response.data != null) {
      List<String> result = ['همه'];

      for (int i = 0; i < response.data!.length; i++) {
        result.add(response.data![i]['name']);
      }

      return result;
    }

    return ['همه'];
  }
}
