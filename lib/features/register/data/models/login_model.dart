// features/login/data/models/login_model.dart

class LoginResult {
  String message;
  bool success;
  LoginModel? loginData;
  LoginResult({
    required this.message,
    required this.success,
    this.loginData,
  });
}

class LoginModel {
  int? id;
  String? username;
  String? email;

  LoginModel({
    this.id,
    this.username,
    this.email,
  });

  factory LoginModel.fromJson(Map<String, dynamic> json) => LoginModel(
        id: json['id'] as int?,
        username: json['username'] as String?,
        email: json['email'] as String?,
      );
}
