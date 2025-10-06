import 'package:e_commerce/bindings/initialBinding.dart';
import 'package:e_commerce/core/constant/AppTheme.dart';
import 'package:e_commerce/core/localization/changeLocal.dart';
import 'package:e_commerce/core/services/services.dart';
import 'package:e_commerce/routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:get_storage/get_storage.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  await initialServices();
  SystemChrome.setSystemUIOverlayStyle(
    SystemUiOverlayStyle(
      systemNavigationBarColor: Color(0xffFBFEFF),
      systemNavigationBarIconBrightness: Brightness.dark,
    ),
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  Widget build(BuildContext context) {
    final localCtrl = Get.put(localController());

    return Obx(() {
      final isArabic = (localCtrl.language.value.languageCode) == 'ar';
      return GetMaterialApp(
        locale: localCtrl.language.value,
        getPages: routes,
        debugShowCheckedModeBanner: false,
        theme: isArabic ? arabicTheme : englishTheme,

        initialBinding: Initialbinding(),
        title: 'E_commerce',
        builder: (context, child) {
          return MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: const TextScaler.linear(1.0)),
            child: child!,
          );
        },
      );
    });
  }
}
