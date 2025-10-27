import 'package:e_commerce/core/api/AppEndpoint.dart';

class RegisterModel {
  final bool status;
  final RegisterDataModel? data;
  final List<String> messages;
  final int code;

  RegisterModel({
    required this.status,
    this.data,
    required this.messages,
    required this.code,
  });

  factory RegisterModel.fromJson(Map<String, dynamic> json) {
    return RegisterModel(
      status: json[ApiKey.status] ?? false,
      data: json[ApiKey.data] != null
          ? RegisterDataModel.fromJson(json[ApiKey.data])
          : null,
      messages: List<String>.from(json[ApiKey.messages] ?? []),
      code: json[ApiKey.code] ?? 0,
    );
  }
}

class RegisterDataModel {
  final String accessToken;
  final String expiresAt;
  final String userId;
  final String userName;

  RegisterDataModel({
    required this.accessToken,
    required this.expiresAt,
    required this.userId,
    required this.userName,
  });

  factory RegisterDataModel.fromJson(Map<String, dynamic> json) {
    return RegisterDataModel(
      accessToken: json[ApiKey.accessToken] ?? '',
      expiresAt: json[ApiKey.expiresAt] ?? '',
      userId: json[ApiKey.userId] ?? '',
      userName: json[ApiKey.userName] ?? '',
    );
  }
}
