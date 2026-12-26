class Constants {
  static const bool useMockApi = true;

  static const String baseUrl = 'mock://jobinja';
  static const String mockBaseUrl = 'http://localhost:3000/api';

  static const String loginEndpoint = '/login/user';
  static const String signupEndpoint = '/join/user';
  static const String jobsEndpoint = '/jobs';
  static const String jobsMetadataEndpoint = '/jobs/metadata';
  static const String companyEndpoint = '/companies';
  static const String profileEndpoint = '/profile';
  static const String appliedJobsEndpoint = '/user/applied-jobs';
  static const String jobCategoriesEndpoint = '/jobs/categories';
  static const String jobLocationsEndpoint = '/jobs/locations';
  static const String skillsSearchEndpoint = '/job-skills/search';

  static const int pageSize = 20;
}
