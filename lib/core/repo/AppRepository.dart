import 'package:dartz/dartz.dart';
import 'package:e_commerce/core/api/AppEndpoint.dart';
import 'package:e_commerce/core/api/apiConsumer.dart';
import 'package:e_commerce/core/errors/serverException.dart';
import 'package:e_commerce/core/errors/errorModel.dart';

class AppRepository {
  final ApiConsumer api;

  AppRepository({required this.api});

  //  login API
  // Future<Either<ErrorModel, LoginModel>> login({
  //   required String email,
  //   required String password,
  // }) async {
  //   try {
  //     final response = await api.post(
  //       AppEndpoint.login,
  //       data: {ApiKey.identifier: email, ApiKey.password: password},
  //     );

  //     final user = LoginModel.fromJson(response);
  //     CacheHelper().removeData(key: ApiKey.token);
  //     CacheHelper().removeData(key: ApiKey.userId);
  //     CacheHelper().saveData(key: ApiKey.token, value: user.accessToken);
  //     CacheHelper().saveData(key: ApiKey.userId, value: user.userId);
  //     return Right(user);
  //   } on ServerException catch (e) {
  //     return Left(e.errModel);
  //   } catch (e) {
  //     return Left(ErrorModel(status: 500, errorMessage: e.toString()));
  //   }
  // }

  Future<Either<ErrorModel, dynamic>> loginData(
    String email,
    String password,
  ) async {
    try {
      final response = await api.post(
        AppEndpoint.login,
        data: {'identifier': email, 'password': password},
      );
      return Right(response);
    } on ServerException catch (e) {
      return Left(e.errModel);
    } catch (e) {
      return Left(ErrorModel(status: 500, errorMessage: e.toString()));
    }
  }
}
