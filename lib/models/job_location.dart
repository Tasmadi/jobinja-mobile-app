class JobLocation {
  String province;
  String? city;

  JobLocation({
    required this.province,
    this.city,
  });

  factory JobLocation.fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return JobLocation(province: '-');
    }

    return JobLocation(
      province: (json['province'] ?? '-') as String,
      city: json['city'] as String?,
    );
  }

  String get display {
    if (city == null || city!.isEmpty || city == province) {
      return province;
    }

    return '$province، $city';
  }

  Map<String, dynamic> toJson() {
    return {
      'province': province,
      'city': city,
    };
  }

  @override
  String toString() {
    return display;
  }
}
