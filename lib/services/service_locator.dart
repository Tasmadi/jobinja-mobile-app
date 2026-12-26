import '../utils/constants.dart';
import 'api_service.dart';
import 'http_api_service.dart';
import 'mock_api_service.dart';

class ServiceLocator {
  static final ApiService api =
      Constants.useMockApi ? MockApiService.instance : HttpApiService();
}
