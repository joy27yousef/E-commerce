class LoginModel {
  final bool status;
  final LoginDataModel? data;
  final List<String> messages;
  final int code;

  LoginModel({
    required this.status,
    this.data,
    required this.messages,
    required this.code,
  });

  factory LoginModel.fromJson(Map<String, dynamic> json) {
    return LoginModel(
      status: json['status'] ?? false,
      data: json['data'] != null ? LoginDataModel.fromJson(json['data']) : null,
      messages: List<String>.from(json['messages'] ?? []),
      code: json['code'] ?? 0,
    );
  }
}

class LoginDataModel {
  final String accessToken;
  final String expiresAt;
  final int userId;
  final String userName;

  LoginDataModel({
    required this.accessToken,
    required this.expiresAt,
    required this.userId,
    required this.userName,
  });

  factory LoginDataModel.fromJson(Map<String, dynamic> json) {
    return LoginDataModel(
      accessToken: json['access_token'] ?? '',
      expiresAt: json['expires_at'] ?? '',
      userId: json['user_id'] ?? 0,
      userName: json['user_name'] ?? '',
    );
  }
}
