import '../models/api_response.dart';
import '../models/api_list_response.dart';
import '../models/api_exception.dart';
import '../models/company.dart';
import '../models/job.dart';
import '../models/login_request.dart';
import '../models/signup_request.dart';
import '../models/user.dart';
import 'api_service.dart';

class HttpApiService implements ApiService {
  Future<ApiResponse<T>> notConfigured<T>() async {
    return ApiResponse.error(
      message: 'HTTP API service is not configured',
      statusCode: 501,
    );
  }

  @override
  Future<ApiResponse<User>> login(LoginRequest request) {
    return notConfigured<User>();
  }

  @override
  Future<ApiResponse<User>> signup(SignupRequest request) {
    return notConfigured<User>();
  }

  @override
  Future<ApiResponse<bool>> logout() {
    return notConfigured<bool>();
  }

  @override
  Future<ApiResponse<User>> getCurrentUser() {
    return notConfigured<User>();
  }

  @override
  Future<ApiListResponse<Job>> getJobs() async {
    throw ApiException(501, 'HTTP API service is not configured');
  }

  @override
  Future<ApiListResponse<Job>> searchJobs({
    required String keyword,
    required String location,
    required String contractType,
  }) async {
    throw ApiException(501, 'HTTP API service is not configured');
  }

  @override
  Future<ApiResponse<Job>> getJobById(String id) {
    return notConfigured<Job>();
  }

  @override
  Future<ApiResponse<Company>> getCompanyBySlug(String slug) {
    return notConfigured<Company>();
  }

  @override
  Future<ApiResponse<Company>> getCompanyById(String id) {
    return notConfigured<Company>();
  }

  @override
  Future<ApiResponse<List<Job>>> getJobsByCompany(Company company) {
    return notConfigured<List<Job>>();
  }

  @override
  Future<ApiResponse<bool>> applyForJob(String jobId) {
    return notConfigured<bool>();
  }

  @override
  Future<ApiResponse<Map<String, dynamic>>> getJobsMetadata() {
    return notConfigured<Map<String, dynamic>>();
  }

  @override
  Future<ApiResponse<List<Job>>> getAppliedJobs() {
    return notConfigured<List<Job>>();
  }

  @override
  Future<ApiResponse<List<Map<String, dynamic>>>> getJobCategories() {
    return notConfigured<List<Map<String, dynamic>>>();
  }

  @override
  Future<ApiResponse<List<Map<String, dynamic>>>> getJobLocations() {
    return notConfigured<List<Map<String, dynamic>>>();
  }

  @override
  Future<ApiResponse<List<Map<String, dynamic>>>> searchSkills(String keyword) {
    return notConfigured<List<Map<String, dynamic>>>();
  }
}
