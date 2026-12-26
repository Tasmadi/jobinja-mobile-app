import '../models/api_response.dart';
import '../models/api_list_response.dart';
import '../models/company.dart';
import '../models/job.dart';
import '../models/login_request.dart';
import '../models/signup_request.dart';
import '../models/user.dart';

abstract class ApiService {
  Future<ApiResponse<User>> login(LoginRequest request);

  Future<ApiResponse<User>> signup(SignupRequest request);

  Future<ApiResponse<bool>> logout();

  Future<ApiResponse<User>> getCurrentUser();

  Future<ApiListResponse<Job>> getJobs();

  Future<ApiListResponse<Job>> searchJobs({
    required String keyword,
    required String location,
    required String contractType,
  });

  Future<ApiResponse<Job>> getJobById(String id);

  Future<ApiResponse<Company>> getCompanyBySlug(String slug);

  Future<ApiResponse<Company>> getCompanyById(String id);

  Future<ApiResponse<List<Job>>> getJobsByCompany(Company company);

  Future<ApiResponse<bool>> applyForJob(String jobId);

  Future<ApiResponse<Map<String, dynamic>>> getJobsMetadata();

  Future<ApiResponse<List<Job>>> getAppliedJobs();

  Future<ApiResponse<List<Map<String, dynamic>>>> getJobCategories();

  Future<ApiResponse<List<Map<String, dynamic>>>> getJobLocations();

  Future<ApiResponse<List<Map<String, dynamic>>>> searchSkills(String keyword);
}
