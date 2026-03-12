import 'package:dartz/dartz.dart';
import 'package:e_commerce/core/api/AppEndpoint.dart';
import 'package:e_commerce/core/api/apiConsumer.dart';
import 'package:e_commerce/core/cache/cacheHelper.dart';
import 'package:e_commerce/core/errors/serverException.dart';
import 'package:e_commerce/core/errors/errorModel.dart';
import 'package:e_commerce/data/models/auth/loginModel.dart';
import 'package:e_commerce/data/models/auth/registerModel.dart';
import 'package:e_commerce/data/models/home/adsSliderModel.dart';
import 'package:e_commerce/data/models/home/brandsModel.dart';
import 'package:e_commerce/data/models/home/categoriesModel.dart';
import 'package:e_commerce/data/models/home/paginatedProductsModel.dart';

class AppRepository {
  final ApiConsumer api;

  AppRepository({required this.api});
  //Auth
  Future<Either<ErrorModel, LoginModel>> loginData(
    String email,
    String password,
  ) async {
    try {
      final response = await api.post(
        AppEndpoint.login,
        data: {ApiKey.identifier: email, ApiKey.password: password},
      );
      final userLogin = LoginModel.fromJson(response);
      CacheHelper().removeData(key: GeneralKey.token);
      CacheHelper().removeData(key: GeneralKey.userId);
      CacheHelper().saveData(
        key: GeneralKey.token,
        value: userLogin.data?.accessToken,
      );
      CacheHelper().saveData(key: ApiKey.userId, value: userLogin.data?.userId);
      return Right(userLogin);
    } on ServerException catch (e) {
      return Left(e.errModel);
    } catch (e) {
      return Left(ErrorModel(status: 500, errorMessage: e.toString()));
    }
  }

  Future<Either<ErrorModel, RegisterModel>> registerData(
    String email,
    String password,
    String name,
  ) async {
    try {
      final response = await api.post(
        AppEndpoint.register,
        data: {
          ApiKey.email: email,
          ApiKey.password: password,
          ApiKey.name: name,
        },
      );
      final registerUser = RegisterModel.fromJson(response);
      CacheHelper().removeData(key: GeneralKey.token);
      CacheHelper().removeData(key: GeneralKey.userId);
      CacheHelper().saveData(
        key: GeneralKey.token,
        value: registerUser.data?.accessToken,
      );
      CacheHelper().saveData(
        key: ApiKey.userId,
        value: registerUser.data?.userId,
      );
      return Right(registerUser);
    } on ServerException catch (e) {
      return Left(e.errModel);
    } catch (e) {
      return Left(ErrorModel(status: 500, errorMessage: e.toString()));
    }
  }

  //categories
  Future<Either<ErrorModel, CategoriesModel>> categoriesData() async {
    try {
      final response = await api.get(AppEndpoint.category);
      final allCategories = CategoriesModel.fromJson(response);
      return Right(allCategories);
    } on ServerException catch (e) {
      return Left(e.errModel);
    } catch (e) {
      return Left(ErrorModel(status: 500, errorMessage: e.toString()));
    }
  }

  // home page ad slider
  Future<Either<ErrorModel, AdsSliderModel>> adsliderData() async {
    try {
      final response = await api.get(AppEndpoint.adSlider);
      final ads = AdsSliderModel.fromJson(response);
      return Right(ads);
    } on ServerException catch (e) {
      return Left(e.errModel);
    } catch (e) {
      return Left(ErrorModel(status: 500, errorMessage: e.toString()));
    }
  }

  //brands
  Future<Either<ErrorModel, AllBrandsModel>> brandsData() async {
    try {
      final response = await api.get(AppEndpoint.brands);
      final brands = AllBrandsModel.fromJson(response);
      return Right(brands);
    } on ServerException catch (e) {
      return Left(e.errModel);
    } catch (e) {
      return Left(ErrorModel(status: 500, errorMessage: e.toString()));
    }
  }
  //Paginated Products
  Future<Either<ErrorModel, PaginatedProductsModel>> paginatedProductsData(String url) async {
    try {
      final response = await api.get('${AppEndpoint.products}$url');
      final products = PaginatedProductsModel.fromJson(response);
      return Right(products);
    } on ServerException catch (e) {
      return Left(e.errModel);
    } catch (e) {
      return Left(ErrorModel(status: 500, errorMessage: e.toString()));
    }
  }
}
