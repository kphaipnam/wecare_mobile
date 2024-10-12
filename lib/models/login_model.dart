class LoginModel {
  String usernameOrEmail;
  String password;

  LoginModel({required this.usernameOrEmail, required this.password});

  Map<String, dynamic> toJson() {
    return {
      'usernameOrEmail': usernameOrEmail,
      'password': password,
    };
  }
}
