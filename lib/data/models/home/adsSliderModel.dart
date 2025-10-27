import 'package:e_commerce/core/api/AppEndpoint.dart';

class AdsSliderModel {
  final bool status;
  final List<AdData> data;
  final List<String> messages;
  final int code;

  AdsSliderModel({
    required this.status,
    required this.data,
    required this.messages,
    required this.code,
  });

  factory AdsSliderModel.fromJson(Map<String, dynamic> json) {
    return AdsSliderModel(
      status: json[ApiKey.status] ?? false,
      data:
          (json[ApiKey.data] as List<dynamic>?)
              ?.map((item) => AdData.fromJson(item))
              .toList() ??
          [],
      messages: List<String>.from(json[ApiKey.messages] ?? []),
      code: json[ApiKey.code] ?? 0,
    );
  }
}

class AdData {
  final String mediaPath;
  final String mimeType;
  final String originalExtension;
  final String mediaSize;
  final String? title;
  final String? desc;
  final int adId;
  final int viewStatus;
  final String url;

  AdData({
    required this.mediaPath,
    required this.mimeType,
    required this.originalExtension,
    required this.mediaSize,
    this.title,
    this.desc,
    required this.adId,
    required this.viewStatus,
    required this.url,
  });

  factory AdData.fromJson(Map<String, dynamic> json) {
    return AdData(
      mediaPath: json[ApiKey.mediaPath] ?? '',
      mimeType: json[ApiKey.mimeType] ?? '',
      originalExtension: json[ApiKey.originalExtension] ?? '',
      mediaSize: json[ApiKey.mediaSize] ?? '',
      title: json[ApiKey.title],
      desc: json[ApiKey.desc],
      adId: json[ApiKey.adId] ?? 0,
      viewStatus: json[ApiKey.viewStatus] ?? 0,
      url: json[ApiKey.url] ?? '',
    );
  }
}
