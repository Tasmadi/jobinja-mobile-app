class Company {
  String id;
  String name;
  String slug;
  String? logo;
  String industry;
  String? about;
  String? size;
  String? location;

  Company({
    required this.id,
    required this.name,
    required this.slug,
    this.logo,
    required this.industry,
    this.about,
    this.size,
    this.location,
  });

  factory Company.fromJson(Map<String, dynamic> json) {
    return Company(
      id: (json['id'] ?? '').toString(),
      name: (json['name'] ?? '') as String,
      slug: (json['slug'] ?? '') as String,
      logo: json['logo'] as String?,
      industry: (json['industry'] ?? '') as String,
      about: json['about'] as String?,
      size: json['size'] as String?,
      location: json['location'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'slug': slug,
      'logo': logo,
      'industry': industry,
      'about': about,
      'size': size,
      'location': location,
    };
  }
}
