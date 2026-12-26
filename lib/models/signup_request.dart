class SignupRequest {
  String firstName;
  String lastName;
  String email;
  String phoneNumber;
  String password;

  SignupRequest({
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.phoneNumber,
    required this.password,
  });

  String get name {
    return '$firstName $lastName';
  }

  Map<String, dynamic> toJson() {
    return {
      'first_name': firstName,
      'last_name': lastName,
      'name': name,
      'email': email,
      'phone_number': phoneNumber,
      'password': password,
    };
  }
}
