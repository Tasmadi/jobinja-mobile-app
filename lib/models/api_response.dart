class ApiResponse<T> {
  bool success;
  int statusCode;
  String message;
  T? data;
  Map<String, dynamic>? meta;

  ApiResponse({
    required this.success,
    required this.statusCode,
    required this.message,
    this.data,
    this.meta,
  });

  factory ApiResponse.success({
    required T data,
    String message = 'Success',
    int statusCode = 200,
    Map<String, dynamic>? meta,
  }) {
    return ApiResponse<T>(
      success: true,
      statusCode: statusCode,
      message: message,
      data: data,
      meta: meta,
    );
  }

  factory ApiResponse.error({
    required String message,
    int statusCode = 400,
  }) {
    return ApiResponse<T>(
      success: false,
      statusCode: statusCode,
      message: message,
      data: null,
    );
  }
}
