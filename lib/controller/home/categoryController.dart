import 'package:dio/dio.dart';
import 'package:e_commerce/core/api/DioConsumer.dart';
import 'package:e_commerce/core/class/apiState.dart';
import 'package:e_commerce/core/errors/errorModel.dart';
import 'package:e_commerce/core/repo/AppRepository.dart';
import 'package:e_commerce/data/models/home/categoriesModel.dart';
import 'package:get/get.dart';

class CategoryController extends GetxController {
  late final AppRepository repo;
  final state = RequestState.idle.obs;
  final error = Rxn<ErrorModel>();
  final categories = <CategoriesDataModel>[].obs;

  final errorMessage = ''.obs;

  @override
  void onInit() {
    repo = AppRepository(api: DioConsumer(dio: Dio()));
    getCategories();
    super.onInit();
  }

  @override
  void onClose() {
    super.onClose();
  }

  Future<void> getCategories() async {
    state.value = RequestState.loading;

    final response = await repo.categoriesData();
    update();
    response.fold(
      (failure) {
        error.value = failure;
        state.value = RequestState.error;
      },

      (categoriesModel) {
        state.value = RequestState.success;
        if (categoriesModel.status && categoriesModel.data != null) {
          categories.assignAll(categoriesModel.data!);
        }
      },
    );
    update();
  }
}
