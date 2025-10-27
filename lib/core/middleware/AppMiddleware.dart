import 'package:e_commerce/core/api/AppEndpoint.dart';
import 'package:e_commerce/core/cache/cacheHelper.dart';
import 'package:e_commerce/core/constant/AppRoutes.dart';
import 'package:e_commerce/core/services/services.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Mymiddleware extends GetMiddleware {
  @override
  int? get priority => 1;

  MyServices myServices = Get.find();

  @override
  RouteSettings? redirect(String? route) {
    String? token = CacheHelper().getDataString(key: GeneralKey.token);

    if (token != null && token.isNotEmpty) {
      return RouteSettings(name: AppRoutes.homepage);
    } else {
      return RouteSettings(name: AppRoutes.login);
    }
  }
}
