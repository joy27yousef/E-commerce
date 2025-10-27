import 'package:e_commerce/core/api/AppEndpoint.dart';

class AllBrandsModel {
  final bool status;
  final List<BrandModel> data;
  final List<String> messages;
  final int code;

  AllBrandsModel({
    required this.status,
    required this.data,
    required this.messages,
    required this.code,
  });

  factory AllBrandsModel.fromJson(Map<String, dynamic> json) {
    return AllBrandsModel(
      status: json[ApiKey.status] ?? false,
      data:
          (json[ApiKey.data] as List<dynamic>?)
              ?.map((item) => BrandModel.fromJson(item))
              .toList() ??
          [],
      messages: List<String>.from(json[ApiKey.messages] ?? []),
      code: json[ApiKey.code] ?? 0,
    );
  }
}

class BrandModel {
  final int id;
  final String name;
  final String logo;

  BrandModel({required this.id, required this.name, required this.logo});

  factory BrandModel.fromJson(Map<String, dynamic> json) {
    return BrandModel(
      id: json[ApiKey.id] ?? 0,
      name: json[ApiKey.name] ?? '',
      logo: json[ApiKey.logo] ?? '',
    );
  }
}
