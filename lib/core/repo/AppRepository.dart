import 'package:dartz/dartz.dart';
import 'package:e_commerce/core/api/AppEndpoint.dart';
import 'package:e_commerce/core/api/apiConsumer.dart';
import 'package:e_commerce/core/cache/cacheHelper.dart';
import 'package:e_commerce/core/errors/serverException.dart';
import 'package:e_commerce/core/errors/errorModel.dart';
import 'package:e_commerce/data/models/auth/loginModel.dart';

class AppRepository {
  final ApiConsumer api;

  AppRepository({required this.api});

  Future<Either<ErrorModel, LoginModel>> loginData(
    String email,
    String password,
  ) async {
    try {
      final response = await api.post(
        AppEndpoint.login,
        data: {'identifier': email, 'password': password},
      );
      final userLogin = LoginModel.fromJson(response);
      CacheHelper().removeData(key: ApiKey.token);
      CacheHelper().removeData(key: ApiKey.userId);
      CacheHelper().saveData(
        key: ApiKey.token,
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
}
