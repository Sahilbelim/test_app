import 'package:dio/dio.dart';
import '../../../../core/constants/api_constants.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/storage/local_storage.dart';
import '../models/user_model.dart';

class AuthRemoteDataSource {
  final Dio _dio = DioClient.instance;

  Future<UserModel> login(String email, String password) async {
    final response = await _dio.post(
      ApiConstants.login,
      data: {
        "email": email,
        "password": password,
      },
    );

    final data = response.data["data"];

    final accessToken = data["accessToken"];
    final refreshToken = data["refreshToken"];

    await LocalStorage.saveTokens(accessToken, refreshToken);

    return UserModel.fromJson(data["user"]);
  }

  Future<UserModel> register(
      String name, String email, String password) async {
    final response = await _dio.post(
      ApiConstants.register,
      data: {
        "name": name,
        "email": email,
        "password": password,
      },
    );

    final data = response.data["data"];

    final accessToken = data["accessToken"];
    final refreshToken = data["refreshToken"];

    await LocalStorage.saveTokens(accessToken, refreshToken);

    return UserModel.fromJson(data["user"]);
  }

  Future<void> logout() async {
    await _dio.post(ApiConstants.logout);
    await LocalStorage.clearTokens();
  }
}