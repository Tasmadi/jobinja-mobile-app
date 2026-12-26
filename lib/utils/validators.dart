class Validators {
  static bool isEmpty(String value) {
    return value.trim().isEmpty;
  }

  static bool isValidEmail(String email) {
    return email.trim().contains('@') && email.trim().contains('.');
  }

  static bool isValidPassword(String password) {
    return password.trim().length >= 6;
  }

  static bool isValidPhoneNumber(String phoneNumber) {
    return phoneNumber.trim().length >= 10;
  }
}
