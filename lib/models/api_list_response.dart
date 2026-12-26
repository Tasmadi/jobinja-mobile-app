import 'page_meta.dart';

class ApiListResponse<T> {
  List<T> data;
  PageMeta meta;

  ApiListResponse({
    required this.data,
    required this.meta,
  });

  factory ApiListResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Map<String, dynamic>) fromItem,
  ) {
    List<T> data = [];

    List<dynamic> items = json['data'] as List<dynamic>? ?? [];

    for (int i = 0; i < items.length; i++) {
      data.add(fromItem(items[i] as Map<String, dynamic>));
    }

    return ApiListResponse<T>(
      data: data,
      meta: PageMeta.fromJson(json['meta'] as Map<String, dynamic>?),
    );
  }
}
