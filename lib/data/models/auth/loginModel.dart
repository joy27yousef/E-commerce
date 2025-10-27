import 'package:e_commerce/core/api/AppEndpoint.dart';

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
      status: json[ApiKey.status] ?? false,
      data: json[ApiKey.data] != null
          ? LoginDataModel.fromJson(json[ApiKey.data])
          : null,
      messages: List<String>.from(json[ApiKey.messages] ?? []),
      code: json[ApiKey.code] ?? 0,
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
      accessToken: json[ApiKey.accessToken] ?? '',
      expiresAt: json[ApiKey.expiresAt] ?? '',
      userId: json[ApiKey.userId] ?? 0,
      userName: json[ApiKey.userName] ?? '',
    );
  }
}
