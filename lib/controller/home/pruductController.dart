import 'package:dio/dio.dart';
import 'package:e_commerce/core/api/dioConsumer.dart';
import 'package:e_commerce/core/class/apiState.dart';
import 'package:e_commerce/core/errors/errorModel.dart';
import 'package:e_commerce/core/repo/AppRepository.dart';
import 'package:e_commerce/data/models/home/paginatedProductsModel.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProductViewController extends GetxController {
  final ScrollController newProductsScroll = ScrollController();
  final ScrollController bestSellingScroll = ScrollController();
  late final AppRepository repo;

  final state = RequestState.idle.obs;
  final error = Rxn<ErrorModel>();
  final newArrived = <Product>[].obs;
  final bestSelling = <Product>[].obs;

  int newProductsPage = 1;
  int bestSellingPage = 1;
  final int perPage = 10;
  bool isLastNew = false;
  bool isLastBest = false;

  @override
  void onInit() {
    super.onInit();
    repo = AppRepository(api: DioConsumer(dio: Dio()));

    getNewProducts();
    getBestSellingProducts();

    newProductsScroll.addListener(() {
      if (newProductsScroll.position.pixels >=
              newProductsScroll.position.maxScrollExtent - 200 &&
          state.value != RequestState.loading &&
          !isLastNew) {
        getNewProducts(loadMore: true);
      }
    });

    bestSellingScroll.addListener(() {
      if (bestSellingScroll.position.pixels >=
              bestSellingScroll.position.maxScrollExtent - 200 &&
          state.value != RequestState.loading &&
          !isLastBest) {
        getBestSellingProducts(loadMore: true);
      }
    });
  }

  Future<void> getNewProducts({bool loadMore = false}) async {
    if (loadMore) {
      newProductsPage++;
    } else {
      newProductsPage = 1;
      newArrived.clear();
      isLastNew = false;
    }

    state.value = RequestState.loading;

    final response = await repo.paginatedProductsData(
      '?sort_by=created_at&per_page=$perPage&page=$newProductsPage',
    );

    response.fold(
      (failure) {
        error.value = failure;
        state.value = RequestState.error;
      },
      (data) {
        state.value = RequestState.success;
        if (data.status && data.data.products.isNotEmpty) {
          newArrived.addAll(data.data.products);
        } else {
          isLastNew = true;
        }
      },
    );
  }

  Future<void> getBestSellingProducts({bool loadMore = false}) async {
    if (loadMore) {
      bestSellingPage++;
    } else {
      bestSellingPage = 1;
      bestSelling.clear();
      isLastBest = false;
    }

    state.value = RequestState.loading;

    final response = await repo.paginatedProductsData(
      '?sort_by=sold_count&per_page=$perPage&page=$bestSellingPage',
    );

    response.fold(
      (failure) {
        error.value = failure;
        state.value = RequestState.error;
      },
      (data) {
        state.value = RequestState.success;
        if (data.status && data.data.products.isNotEmpty) {
          bestSelling.addAll(data.data.products);
        } else {
          isLastBest = true;
        }
      },
    );
  }

  @override
  void onClose() {
    newProductsScroll.dispose();
    bestSellingScroll.dispose();
    super.onClose();
  }
}
