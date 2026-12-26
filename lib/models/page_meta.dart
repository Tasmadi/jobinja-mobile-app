class PageMeta {
  int currentPage;
  int lastPage;
  int perPage;
  int total;

  PageMeta({
    required this.currentPage,
    required this.lastPage,
    required this.perPage,
    required this.total,
  });

  bool get hasMore {
    return currentPage < lastPage;
  }

  factory PageMeta.fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return PageMeta(
        currentPage: 1,
        lastPage: 1,
        perPage: 20,
        total: 0,
      );
    }

    return PageMeta(
      currentPage: (json['current_page'] ?? 1) as int,
      lastPage: (json['last_page'] ?? 1) as int,
      perPage: (json['per_page'] ?? 20) as int,
      total: (json['total'] ?? 0) as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'current_page': currentPage,
      'last_page': lastPage,
      'per_page': perPage,
      'total': total,
    };
  }
}
