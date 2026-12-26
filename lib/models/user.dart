class User {
  int id;
  String firstName;
  String lastName;
  String email;
  String phoneNumber;
  String? profilePhotoAddr;
  String? title;

  User({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.phoneNumber,
    this.profilePhotoAddr,
    this.title,
  });

  String get fullName {
    return '$firstName $lastName';
  }

  String get name {
    return fullName;
  }

  factory User.fromJson(Map<String, dynamic> json) {
    String name = (json['name'] ?? '').toString();
    String firstName = (json['first_name'] ?? '').toString();
    String lastName = (json['last_name'] ?? '').toString();

    if (firstName.isEmpty && lastName.isEmpty && name.isNotEmpty) {
      List<String> parts = name.split(' ');
      firstName = parts.first;
      lastName = parts.length > 1 ? parts.sublist(1).join(' ') : '';
    }

    return User(
      id: (json['id'] ?? 0) as int,
      firstName: firstName,
      lastName: lastName,
      email: (json['email'] ?? '') as String,
      phoneNumber: (json['phone_number'] ?? json['phone'] ?? '') as String,
      profilePhotoAddr:
          (json['profile_photo_addr'] ?? json['avatar']) as String?,
      title: json['title'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'first_name': firstName,
      'last_name': lastName,
      'name': fullName,
      'email': email,
      'phone_number': phoneNumber,
      'profile_photo_addr': profilePhotoAddr,
      'title': title,
    };
  }
}
