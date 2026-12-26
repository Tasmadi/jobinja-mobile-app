import '../services/service_locator.dart';
import '../models/company.dart';
import '../models/job.dart';

class CompanyPresenter {
  var apiService = ServiceLocator.api;

  Future<Company?> getCompanyById(String id) async {
    final response = await apiService.getCompanyById(id);

    if (response.success) {
      return response.data;
    }

    return null;
  }

  Future<Company?> getCompanyBySlug(String slug) async {
    final response = await apiService.getCompanyBySlug(slug);

    if (response.success) {
      return response.data;
    }

    return null;
  }

  Future<List<Job>> getJobsByCompany(Company company) async {
    final response = await apiService.getJobsByCompany(company);

    if (response.success && response.data != null) {
      return response.data!;
    }

    return [];
  }
}
