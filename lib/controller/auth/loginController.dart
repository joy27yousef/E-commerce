import 'package:dio/dio.dart';
import 'package:e_commerce/core/api/DioConsumer.dart';
import 'package:e_commerce/core/cache/cacheHelper.dart';
import 'package:e_commerce/core/class/apiState.dart';
import 'package:e_commerce/core/constant/AppColor.dart';
import 'package:e_commerce/core/constant/AppRoutes.dart';
import 'package:e_commerce/core/errors/errorModel.dart';
import 'package:e_commerce/core/function/showCustomSnackbar.dart';
import 'package:e_commerce/core/repo/AppRepository.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

class LoginController extends GetxController {
  late final AppRepository repo;
  GlobalKey<FormState> formstate = GlobalKey<FormState>();

  final state = RequestState.idle.obs;
  final error = Rxn<ErrorModel>();

  final errorMessage = ''.obs;

  late TextEditingController email;
  late TextEditingController password;

  @override
  void onInit() {
    repo = AppRepository(api: DioConsumer(dio: Dio()));
    email = TextEditingController();
    password = TextEditingController();
    super.onInit();
  }

  @override
  void onClose() {
    email.dispose();
    password.dispose();
    super.onClose();
  }

  Future<void> login(BuildContext context) async {
    if (formstate.currentState?.validate() ?? false) {
      state.value = RequestState.loading;

      final response = await repo.loginData(email.text, password.text);
      update();

      response.fold(
        (failure) {
          error.value = failure;
          state.value = RequestState.error;

          showCustomSnackbar(
            title: "فشل",
            message: failure.errorMessage, // دايمًا String الآن
            icon: Icons.error,
            backgroundColor: Colors.redAccent,
            context: context,
          );
        },

        (data) {
          // user.value = data;
          state.value = RequestState.success;
          if (data['status'] == true) {
            CacheHelper().removeData(key: 'token');
            CacheHelper().removeData(key: 'userId');
            CacheHelper().saveData(
              key: 'token',
              value: data['data']['access_token'],
            );
            CacheHelper().saveData(
              key: 'userId',
              value: data['data']['user_id'],
            );

            context.goNamed(AppRoutes.homepage);
            // showCustomSnackbar(
            //   title: "إلى اللقاء",
            //   message: data['messages'][0] ?? "تم تسجيل الدخول بنجاح ✅",
            //   icon: Icons.login_outlined,
            //   backgroundColor: Appcolor.black,
            //   context: context,
            // );
          } else {
            showCustomSnackbar(
              title: "فشل",
              message: data['messages'] ?? "بيانات غير صحيحة",
              icon: Icons.error,
              backgroundColor: Colors.redAccent,
              context: context,
            );
          }
        },
      );
      update();
    }
  }
}
