import '../models/user.dart';
import '../models/company.dart';
import '../models/job.dart';
import '../models/signup_request.dart';
import '../models/api_response.dart';
import '../models/api_list_response.dart';
import '../models/page_meta.dart';
import '../models/job_location.dart';
import '../models/salary.dart';
import '../models/login_request.dart';
import 'api_service.dart';

class MockApiService implements ApiService {
  User? currentUser;
  List<String> appliedJobIds = [];
  Map<String, String> userPasswords = {
    'demo1@example.com': 'demo-pass-123',
    'demo2@example.com': 'demo-pass-123',
  };
  static final MockApiService instance = MockApiService();

  Duration latency = Duration(milliseconds: 600);

  List<User> users = [
    User(
      id: 1,
      firstName: 'کاربر',
      lastName: 'آزمایشی',
      email: 'demo1@example.com',
      phoneNumber: '00000000001',
      profilePhotoAddr: null,
      title: 'توسعه‌دهنده فلاتر',
    ),
    User(
      id: 2,
      firstName: 'کاربر',
      lastName: 'نمونه',
      email: 'demo2@example.com',
      phoneNumber: '00000000002',
      profilePhotoAddr: null,
      title: 'طراح رابط کاربری',
    ),
  ];

  List<Company> companies = [
    Company(
      id: 'company_1',
      name: 'جابینجا',
      slug: 'jobinja',
      logo: null,
      industry: 'فناوری اطلاعات',
      about: 'جابینجا یک پلتفرم کاریابی و استخدام آنلاین است.',
      size: '۵۰ تا ۲۰۰ نفر',
      location: 'تهران',
    ),
    Company(
      id: 'company_2',
      name: 'دیجی‌کالا',
      slug: 'digikala',
      logo: null,
      industry: 'تجارت الکترونیک',
      about: 'دیجی‌کالا یکی از بزرگ‌ترین شرکت‌های تجارت الکترونیک ایران است.',
      size: 'بیش از ۵۰۰ نفر',
      location: 'تهران',
    ),
    Company(
      id: 'company_3',
      name: 'اسنپ',
      slug: 'snapp',
      logo: null,
      industry: 'حمل و نقل',
      about: 'اسنپ در حوزه حمل و نقل هوشمند و خدمات آنلاین فعالیت می‌کند.',
      size: 'بیش از ۵۰۰ نفر',
      location: 'شیراز',
    ),
  ];

  List<Job> makeJobs() {
    return [
      Job(
        id: 'job_1',
        title: 'توسعه‌دهنده فلاتر',
        company: companies[0],
        location: JobLocation(
          province: 'تهران',
          city: 'تهران',
        ),
        contractType: 'تمام وقت',
        salary: Salary(
          display: 'حقوق توافقی',
        ),
        publishedAt: '1405/03/10',
        experienceLevel: 'کمتر از سه سال',
        isRemote: false,
        description:
            'توسعه اپلیکیشن موبایل با Flutter و ارتباط با APIهای سمت سرور.',
        skills: [
          'Flutter',
          'Dart',
          'REST API',
          'MVP',
        ],
      ),
      Job(
        id: 'job_2',
        title: 'توسعه‌دهنده بک‌اند',
        company: companies[1],
        location: JobLocation(
          province: 'اصفهان',
          city: 'اصفهان',
        ),
        contractType: 'دورکاری',
        salary: Salary(
          amount: 60000000,
          isNegotiable: false,
          display: '40 تا 60 میلیون',
        ),
        publishedAt: '1405/03/08',
        experienceLevel: 'سه تا شش سال',
        isRemote: true,
        description:
            'طراحی و پیاده‌سازی سرویس‌های بک‌اند و مدیریت پایگاه داده.',
        skills: [
          'Node.js',
          'Database',
          'API',
          'Git',
        ],
      ),
      Job(
        id: 'job_3',
        title: 'طراح UI/UX',
        company: companies[2],
        location: JobLocation(
          province: 'فارس',
          city: 'شیراز',
        ),
        contractType: 'تمام وقت',
        salary: Salary(
          display: 'حقوق توافقی',
        ),
        publishedAt: '1405/03/05',
        experienceLevel: 'کمتر از سه سال',
        isRemote: false,
        description:
            'طراحی رابط کاربری و تجربه کاربری برای اپلیکیشن‌های موبایل.',
        skills: [
          'Figma',
          'UI Design',
          'UX Research',
        ],
      ),
    ];
  }

  @override
  Future<ApiListResponse<Job>> getJobs() async {
    await Future.delayed(latency);

    List<Job> jobs = makeJobs();

    return ApiListResponse<Job>(
      data: jobs,
      meta: PageMeta(
        currentPage: 1,
        lastPage: 1,
        perPage: jobs.length,
        total: jobs.length,
      ),
    );
  }

  @override
  Future<ApiListResponse<Job>> searchJobs({
    required String keyword,
    required String location,
    required String contractType,
  }) async {
    await Future.delayed(latency);

    List<Job> jobs = makeJobs();
    List<Job> result = [];

    for (int i = 0; i < jobs.length; i++) {
      bool matchesKeyword = keyword.isEmpty ||
          jobs[i].title.toLowerCase().contains(keyword.toLowerCase()) ||
          jobs[i].company.name.toLowerCase().contains(keyword.toLowerCase()) ||
          jobs[i]
              .skills
              .any((skill) => skill.toLowerCase().contains(keyword.toLowerCase()));

      bool matchesLocation = location == 'همه' || location == 'All' ||
          jobs[i].location.province == location ||
          jobs[i].location.city == location;

      bool matchesContractType =
          contractType == 'همه' || contractType == 'All' || jobs[i].contractType == contractType;

      if (matchesKeyword && matchesLocation && matchesContractType) {
        result.add(jobs[i]);
      }
    }

    return ApiListResponse<Job>(
      data: result,
      meta: PageMeta(
        currentPage: 1,
        lastPage: 1,
        perPage: result.length,
        total: result.length,
      ),
    );
  }

  @override
  Future<ApiResponse<Job>> getJobById(String id) async {
    await Future.delayed(latency);

    List<Job> jobs = makeJobs();

    for (int i = 0; i < jobs.length; i++) {
      if (jobs[i].id == id) {
        return ApiResponse.success(
          data: jobs[i],
          message: 'Job loaded successfully',
          statusCode: 200,
        );
      }
    }

    return ApiResponse.error(
      message: 'Job not found',
      statusCode: 404,
    );
  }

  @override
  Future<ApiResponse<bool>> applyForJob(String jobId) async {
    await Future.delayed(latency);

    if (currentUser == null) {
      return ApiResponse.error(
        message: 'User is not logged in',
        statusCode: 401,
      );
    }

    if (appliedJobIds.contains(jobId)) {
      return ApiResponse.error(
        message: 'You have already applied for this job',
        statusCode: 409,
      );
    }

    appliedJobIds.add(jobId);

    return ApiResponse.success(
      data: true,
      message: 'Resume sent successfully',
      statusCode: 200,
    );
  }

  @override
  Future<ApiResponse<Company>> getCompanyBySlug(String slug) async {
    await Future.delayed(latency);

    for (int i = 0; i < companies.length; i++) {
      if (companies[i].slug == slug) {
        return ApiResponse.success(
          data: companies[i],
          message: 'Company loaded successfully',
          statusCode: 200,
        );
      }
    }

    return ApiResponse.error(
      message: 'Company not found',
      statusCode: 404,
    );
  }

  @override
  Future<ApiResponse<Company>> getCompanyById(String id) async {
    await Future.delayed(latency);

    for (int i = 0; i < companies.length; i++) {
      if (companies[i].id == id) {
        return ApiResponse.success(
          data: companies[i],
          message: 'Company loaded successfully',
          statusCode: 200,
        );
      }
    }

    return ApiResponse.error(
      message: 'Company not found',
      statusCode: 404,
    );
  }

  @override
  Future<ApiResponse<List<Job>>> getJobsByCompany(Company company) async {
    await Future.delayed(latency);

    List<Job> jobs = makeJobs();
    List<Job> foundJobs = [];

    for (int i = 0; i < jobs.length; i++) {
      if (jobs[i].company.id == company.id) {
        foundJobs.add(jobs[i]);
      }
    }

    return ApiResponse.success(
      data: foundJobs,
      message: 'Company jobs loaded successfully',
      statusCode: 200,
    );
  }

  @override
  Future<ApiResponse<User>> login(LoginRequest request) async {
    await Future.delayed(latency);

    String cleanEmail = request.email.trim().toLowerCase();
    String cleanPassword = request.password.trim();

    if (userPasswords[cleanEmail] != cleanPassword) {
      currentUser = null;

      return ApiResponse.error(
        message: 'Email or password is incorrect',
        statusCode: 401,
      );
    }

    for (int i = 0; i < users.length; i++) {
      if (users[i].email.toLowerCase() == cleanEmail) {
        currentUser = users[i];

        return ApiResponse.success(
          data: currentUser!,
          message: 'Login successful',
          statusCode: 200,
          meta: {
            'token': 'mock_token_${currentUser!.id}',
          },
        );
      }
    }

    currentUser = null;

    return ApiResponse.error(
      message: 'User not found',
      statusCode: 404,
    );
  }

  @override
  Future<ApiResponse<User>> signup(SignupRequest request) async {
    await Future.delayed(latency);

    String cleanEmail = request.email.trim().toLowerCase();
    String cleanPassword = request.password.trim();

    for (int i = 0; i < users.length; i++) {
      if (users[i].email.toLowerCase() == cleanEmail) {
        return ApiResponse.error(
          message: 'Email already exists',
          statusCode: 409,
        );
      }
    }

    User newUser = User(
      id: users.length + 1,
      firstName: request.firstName.trim(),
      lastName: request.lastName.trim(),
      email: request.email.trim(),
      phoneNumber: request.phoneNumber.trim(),
      profilePhotoAddr: null,
      title: 'کارجو',
    );

    users.add(newUser);
    userPasswords[cleanEmail] = cleanPassword;
    currentUser = newUser;

    return ApiResponse.success(
      data: newUser,
      message: 'Signup successful',
      statusCode: 201,
      meta: {
        'token': 'mock_token_${newUser.id}',
      },
    );
  }

  @override
  Future<ApiResponse<User>> getCurrentUser() async {
    await Future.delayed(Duration(milliseconds: 200));

    if (currentUser == null) {
      return ApiResponse.error(
        message: 'No user logged in',
        statusCode: 401,
      );
    }

    return ApiResponse.success(
      data: currentUser!,
      message: 'Current user loaded',
      statusCode: 200,
    );
  }

  @override
  Future<ApiResponse<bool>> logout() async {
    await Future.delayed(Duration(milliseconds: 200));

    currentUser = null;

    return ApiResponse.success(
      data: true,
      message: 'Logout successful',
      statusCode: 200,
    );
  }

  @override
  Future<ApiResponse<Map<String, dynamic>>> getJobsMetadata() async {
    await Future.delayed(latency);

    Map<String, dynamic> metadata = {
      'job_categories': [
        {
          'id': 'software',
          'title': 'نرم‌افزار و برنامه‌نویسی',
          'jobs_count': 2,
        },
        {
          'id': 'design',
          'title': 'طراحی',
          'jobs_count': 1,
        },
      ],
      'company_categories': [
        {
          'id': 'it',
          'title': 'فناوری اطلاعات',
          'jobs_count': 1,
        },
        {
          'id': 'ecommerce',
          'title': 'تجارت الکترونیک',
          'jobs_count': 1,
        },
        {
          'id': 'transport',
          'title': 'حمل و نقل',
          'jobs_count': 1,
        },
      ],
      'locations': [
        {
          'id': 'tehran',
          'title': 'تهران',
          'jobs_count': 1,
        },
        {
          'id': 'isfahan',
          'title': 'اصفهان',
          'jobs_count': 1,
        },
        {
          'id': 'shiraz',
          'title': 'شیراز',
          'jobs_count': 1,
        },
      ],
      'company_sizes': [
        {
          'id': 'small',
          'title': 'کمتر از ۵۰ نفر',
          'jobs_count': 1,
        },
        {
          'id': 'medium',
          'title': '۵۰ تا ۲۰۰ نفر',
          'jobs_count': 2,
        },
      ],
    };

    return ApiResponse.success(
      data: metadata,
      message: 'Jobs metadata loaded successfully',
      statusCode: 200,
    );
  }

  @override
  Future<ApiResponse<List<Job>>> getAppliedJobs() async {
    await Future.delayed(latency);

    if (currentUser == null) {
      return ApiResponse.error(
        message: 'User is not logged in',
        statusCode: 401,
      );
    }

    List<Job> jobs = makeJobs();
    List<Job> appliedJobs = [];

    for (int i = 0; i < jobs.length; i++) {
      if (appliedJobIds.contains(jobs[i].id)) {
        appliedJobs.add(jobs[i]);
      }
    }

    return ApiResponse.success(
      data: appliedJobs,
      message: 'Applied jobs loaded successfully',
      statusCode: 200,
    );
  }

  @override
  Future<ApiResponse<List<Map<String, dynamic>>>> getJobCategories() async {
    await Future.delayed(latency);

    List<Map<String, dynamic>> categories = [
      {
        'id': 1,
        'machine_name': 'web-software-development',
        'name': 'وب، برنامه‌نویسی و نرم‌افزار',
        'english_name': 'web, software development',
        'icon': null,
        'popularity': 9,
        'home_popularity': 10,
      },
      {
        'id': 2,
        'machine_name': 'design',
        'name': 'طراحی',
        'english_name': 'design',
        'icon': null,
        'popularity': 7,
        'home_popularity': 8,
      },
    ];

    return ApiResponse.success(
      data: categories,
      message: 'Job categories loaded successfully',
      statusCode: 200,
    );
  }

  @override
  Future<ApiResponse<List<Map<String, dynamic>>>> getJobLocations() async {
    await Future.delayed(latency);

    List<Map<String, dynamic>> locations = [
      {
        'id': 1,
        'english_name': 'Tehran',
        'name': 'تهران',
        'slug': 'tehran',
      },
      {
        'id': 2,
        'english_name': 'Isfahan',
        'name': 'اصفهان',
        'slug': 'isfahan',
      },
      {
        'id': 3,
        'english_name': 'Shiraz',
        'name': 'شیراز',
        'slug': 'shiraz',
      },
    ];

    return ApiResponse.success(
      data: locations,
      message: 'Locations loaded successfully',
      statusCode: 200,
    );
  }

  @override
  Future<ApiResponse<List<Map<String, dynamic>>>> searchSkills(
      String keyword) async {
    await Future.delayed(latency);

    List<Map<String, dynamic>> allSkills = [
      {
        'id': 472,
        'name': 'Python',
        'suggested': false,
        'is_new': false,
        'active': 1,
        'total': 13001,
      },
      {
        'id': 473,
        'name': 'Flutter',
        'suggested': true,
        'is_new': false,
        'active': 1,
        'total': 8200,
      },
      {
        'id': 474,
        'name': 'Dart',
        'suggested': true,
        'is_new': false,
        'active': 1,
        'total': 5200,
      },
    ];

    List<Map<String, dynamic>> result = [];

    for (int i = 0; i < allSkills.length; i++) {
      if (allSkills[i]['name']
          .toString()
          .toLowerCase()
          .contains(keyword.toLowerCase())) {
        result.add(allSkills[i]);
      }
    }

    return ApiResponse.success(
      data: result,
      message: 'Skills loaded successfully',
      statusCode: 200,
    );
  }
}
