import 'package:e_commerce/core/api/AppEndpoint.dart';

class CategoriesModel {
  final bool status;
  final List<CategoriesDataModel>? data;
  final List<String> messages;
  final int code;

  CategoriesModel({
    required this.status,
    this.data,
    required this.messages,
    required this.code,
  });

  factory CategoriesModel.fromJson(Map<String, dynamic> json) {
    return CategoriesModel(
      status: json[ApiKey.status] ?? false,
      data: json[ApiKey.data] != null
          ? (json[ApiKey.data] as List)
                .map((item) => CategoriesDataModel.fromJson(item))
                .toList()
          : [],
      messages: List<String>.from(json[ApiKey.messages] ?? []),
      code: json[ApiKey.code] ?? 0,
    );
  }

}

class CategoriesDataModel {
  final int categoryId;
  final String title;
  final String logo;
  final int viewStatus;
  final int level;
  final List<CategoriesDataModel> childs;

  CategoriesDataModel({
    required this.categoryId,
    required this.title,
    required this.logo,
    required this.viewStatus,
    required this.level,
    required this.childs,
  });

  factory CategoriesDataModel.fromJson(Map<String, dynamic> json) {
    return CategoriesDataModel(
      categoryId: json[ApiKey.categoryId] ?? 0,
      title: json[ApiKey.title] ?? '',
      logo: json[ApiKey.logo] ?? '',
      viewStatus: json[ApiKey.viewStatus] ?? 0,
      level: json[ApiKey.level] ?? 0,
      childs: json[ApiKey.childs] != null
          ? (json[ApiKey.childs] as List)
                .map((child) => CategoriesDataModel.fromJson(child))
                .toList()
          : [],
    );
  }
}
