import 'package:dio/dio.dart';
import 'package:e_commerce/core/api/DioConsumer.dart';
import 'package:e_commerce/core/class/apiState.dart';
import 'package:e_commerce/core/constant/AppRoutes.dart';
import 'package:e_commerce/core/errors/errorModel.dart';
import 'package:e_commerce/core/function/showCustomSnackbar.dart';
import 'package:e_commerce/core/repo/AppRepository.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

class RegisterController extends GetxController {
  late final AppRepository repo;
  GlobalKey<FormState> formstate = GlobalKey<FormState>();

  final state = RequestState.idle.obs;
  final error = Rxn<ErrorModel>();

  final errorMessage = ''.obs;

  late TextEditingController email;
  late TextEditingController password;
  late TextEditingController name;

  @override
  void onInit() {
    repo = AppRepository(api: DioConsumer(dio: Dio()));
    email = TextEditingController();
    password = TextEditingController();
    name = TextEditingController();
    super.onInit();
  }

  @override
  void onClose() {
    email.dispose();
    name.dispose();
    password.dispose();
    super.onClose();
  }

  Future<void> Register(BuildContext context) async {
    if (formstate.currentState?.validate() ?? false) {
      state.value = RequestState.loading;

      final response = await repo.registerData(
        email.text,
        password.text,
        name.text,
      );
      update();
      response.fold(
        (failure) {
          error.value = failure;
          state.value = RequestState.error;
          showOverlayNotification(
            context,
            message: failure.errorMessage,
            icon: Icons.error_outline,
          );
        },

        (registerModel) {
          state.value = RequestState.success;
          if (registerModel.status) {
            showOverlayNotification(context, message: "successfully register");
            context.goNamed(AppRoutes.homepage);
          } else {}
        },
      );
      update();
    }
  }
}
