import 'package:flutter/material.dart';

import 'views/company_screen.dart';
import 'views/home_screen.dart';
import 'views/job_detail_screen.dart';
import 'views/login_screen.dart';
import 'views/profile_screen.dart';
import 'views/signup_screen.dart';

class AppRoutes {
  static const String login = '/login';
  static const String signup = '/signup';
  static const String home = '/home';
  static const String profile = '/profile';
  static const String jobDetail = '/job-detail';
  static const String company = '/company';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    if (settings.name == login) {
      return MaterialPageRoute(builder: (_) => LoginScreen());
    }

    if (settings.name == signup) {
      return MaterialPageRoute(builder: (_) => SignupScreen());
    }

    if (settings.name == home) {
      return MaterialPageRoute(builder: (_) => HomeScreen());
    }

    if (settings.name == profile) {
      return MaterialPageRoute(builder: (_) => ProfileScreen());
    }

    if (settings.name == jobDetail) {
      return MaterialPageRoute(
        builder: (_) => JobDetailScreen(
          jobId: settings.arguments as String,
        ),
      );
    }

    if (settings.name == company) {
      return MaterialPageRoute(
        builder: (_) => CompanyScreen(
          companySlug: settings.arguments as String,
        ),
      );
    }

    return MaterialPageRoute(builder: (_) => LoginScreen());
  }
}
